import 'dart:io';

import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/core.dart' hide UserModel;
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/services/callkit_service.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/calls/data/repositories/call_repository.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// Background message handler - extracted to top level
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  // This runs in a separate isolate where the UI never loaded translations:
  // load them in the user's language so S.current works and notification
  // text isn't stuck in English (or crashing on a null S instance).
  try {
    await S.load(Locale(await CacheHelper.getAppLang()));
  } on Object catch (e) {
    debugPrint('FCM background: could not load translations: $e');
  }
  FcmService._logMessage(message, "BACKGROUND");
  if (FcmService._isIncomingCallMessage(message)) {
    // Android: a real ringing call screen with Accept / Decline (full screen
    // over the lock screen). Falls back to the plain notification if the
    // native UI can't be shown. iOS rings through CallKit from the VoIP
    // push (AppDelegate.swift), so it keeps the notification here.
    final shown = await CallKitService.showIncomingCall(message.data);
    if (!shown) await FcmService._showIncomingCallNotification(message);
  } else if (FcmService._isCallEndMessage(message)) {
    // The caller hung up before we answered: stop the ringing screen.
    final sessionId = FcmService._extractCallId(message.data['session_id']);
    if (sessionId != null) await CallKitService.endCall(sessionId);
  } else if (message.notification == null) {
    // Messages with a `notification` block are already displayed by the OS
    // (iOS and Android) while the app is in the background - showing a
    // local copy too produced duplicates. Only data-only messages need us.
    await FcmService._showNotification(message);
  }
}

class FcmService {
  // Private static instances
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  // Notification settings constants
  static const _androidSettings = AndroidInitializationSettings(
    '@drawable/ic_notification',
  );
  static const _iosSettings = DarwinInitializationSettings();
  static const _initSettings = InitializationSettings(
    android: _androidSettings,
    iOS: _iosSettings,
  );
  static const _incomingCallChannelId = 'incoming_call_channel';
  static const _incomingCallPayloadPrefix = 'call:';

  /// Main FCM initialization method
  static Future<void> fcmInit() async {
    try {
      _logInit();
      await _initLocalNotifications();
      await _requestPermissions();
      _setupMessageHandlers();
      _setupTokenRefresh();
      await getDeviceToken();
      await _testNotificationPermissions();
      debugPrint("✅ FCM initialization completed successfully");
    } catch (e, st) {
      _logError("FCM initialization failed", e, st);
    }
  }

  /// Initialize local notifications with tap handling
  static Future<void> _initLocalNotifications() async {
    debugPrint("🔔 Initializing local notifications...");

    final initialized = await _localNotifications.initialize(
      _initSettings,
      onDidReceiveNotificationResponse: _handleNotificationTap,
    );

    if (initialized ?? false) {
      await _createNotificationChannels();
      debugPrint("✅ Local notifications initialized successfully");
    } else {
      debugPrint("❌ Failed to initialize local notifications");
    }
  }

  /// Handle notification tap
  static void _handleNotificationTap(NotificationResponse details) {
    debugPrint("🔔 Notification tapped: ${details.payload}");

    final payload = details.payload ?? '';
    if (payload.startsWith(_incomingCallPayloadPrefix)) {
      final callId = int.tryParse(
        payload.substring(_incomingCallPayloadPrefix.length),
      );
      if (callId != null) _fetchAndRingIncomingCall(callId);
      return;
    }

    final orderId = int.tryParse(payload);
    if (orderId != null) {
      _navigateToOrderDetails(orderId);
    }
  }

  /// Create Android notification channels
  static Future<void> _createNotificationChannels() async {
    final androidPlugin = _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    if (androidPlugin != null) {
      const channels = [
        AndroidNotificationChannel(
          FirebaseConstants.fcmChannelId,
          'High Importance Notifications',
          description: 'This channel is used for important notifications.',
          importance: Importance.max,
          enableLights: true,
        ),
        AndroidNotificationChannel(
          'test_channel',
          'Test Notifications',
          description: 'Test channel for debugging',
          importance: Importance.max,
        ),
        AndroidNotificationChannel(
          _incomingCallChannelId,
          'Incoming Calls',
          description: 'Rings for incoming SnapCalls calls.',
          importance: Importance.max,
          sound: RawResourceAndroidNotificationSound('ringtone'),
        ),
      ];

      for (final channel in channels) {
        await androidPlugin.createNotificationChannel(channel);
      }
      debugPrint("✅ Android notification channels created");
    }
  }

  /// Request notification permissions
  static Future<void> _requestPermissions() async {
    debugPrint("📋 Requesting notification permissions...");

    final settings = await _messaging.requestPermission();
    _logPermissionResult(settings);

    // Android specific permissions
    final androidPlugin = _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    if (androidPlugin != null) {
      final granted = await androidPlugin.requestNotificationsPermission();
      final enabled = await androidPlugin.areNotificationsEnabled();
      debugPrint(
        "📱 Android notifications - granted: $granted, enabled: $enabled",
      );
    }
  }

  /// Setup message handlers
  static void _setupMessageHandlers() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    _handleAppOpenedFromNotification();
    debugPrint("✅ Message handlers registered");
  }

  /// Handle foreground messages
  static void _handleForegroundMessage(RemoteMessage message) {
    _logMessage(message, "FOREGROUND");
    if (_isIncomingCallMessage(message)) {
      _handleIncomingCallForeground(message);
      return;
    }
    if (_isCallEndMessage(message)) {
      _handleCallEndForeground(message);
      return;
    }
    _showNotification(message);
    _handleOrderNavigation(message);
  }

  /// Handle app opened from notification
  static void _handleAppOpenedFromNotification() {
    // From terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        debugPrint("🔔 App opened from terminated state: ${message.messageId}");
        _handleOpenedMessage(message);
      }
    });

    // From background state
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      debugPrint("🔔 App opened from background: ${message.messageId}");
      _handleOpenedMessage(message);
    });
  }

  /// The user tapped a push: an incoming call goes to the ringing screen
  /// (if it's still ringing), anything else to the notifications list.
  static void _handleOpenedMessage(RemoteMessage message) {
    if (_isIncomingCallMessage(message)) {
      final callId = _incomingCallId(message.data);
      if (callId != null) {
        _fetchAndRingIncomingCall(callId);
        return;
      }
    }
    _navigateToNotifications();
  }

  /// The confirmed payload carries `session_id`; `call_id` is kept as a
  /// fallback for older payloads.
  static int? _incomingCallId(Map<String, dynamic> data) =>
      _extractCallId(data['session_id']) ?? _extractCallId(data['call_id']);

  /// Callback function to update FCM token on server when it refreshes
  /// This is set from outside to avoid circular dependencies
  static Future<void> Function(String)? onTokenRefreshCallback;

  /// Setup token refresh listener
  static void _setupTokenRefresh() {
    _messaging.onTokenRefresh.listen((newToken) async {
      debugPrint("♻️ FCM Token refreshed: ${newToken.substring(0, 20)}...");
      await CacheHelper.setSecuredString(CacheConstants.fcmToken, newToken);

      // Update FCM token on server when it refreshes
      if (onTokenRefreshCallback != null) {
        try {
          await onTokenRefreshCallback!(newToken);
        } catch (e) {
          debugPrint(
            "⚠️ Failed to update FCM token on server after refresh: $e",
          );
        }
      }
    });
    debugPrint("✅ Token refresh listener registered");
  }

  /// Show notification
  static Future<void> _showNotification(RemoteMessage message) async {
    const notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        FirebaseConstants.fcmChannelId,
        'High Importance Notifications',
        channelDescription: 'This channel is used for important notifications.',
        importance: Importance.max,
        priority: Priority.high,
        icon: '@drawable/ic_notification',
        enableLights: true,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    final title = _extractTitle(message);
    final body = _extractBody(message);
    final notificationId = _generateNotificationId();

    debugPrint("📩 Showing notification - Title: $title, Body: $body");

    try {
      await _localNotifications.show(
        notificationId,
        title,
        body,
        notificationDetails,
        payload: message.data['order_id'],
      );
      debugPrint("✅ Notification shown successfully!");
    } catch (e) {
      debugPrint("❌ Failed to show notification: $e");
    }
  }

  /// Handle order navigation for foreground messages
  static void _handleOrderNavigation(RemoteMessage message) {
    final orderId = _extractOrderId(message.data['order_id']);
    if (orderId != null) {
      debugPrint("🚀 Navigating to order details: $orderId");
      _navigateToOrderDetails(orderId);
    } else {
      debugPrint("ℹ️ No valid order_id; skipping navigation");
    }
  }

  /// Whether this push represents an incoming call. Confirmed payload shape
  /// (verified against a real push from the backend):
  /// `data: {action: 'incoming_call', type: 'call', session_id, channel,
  /// caller_id, caller_name, caller_avatar, caller_phone, receiver_id,
  /// receiver_name, receiver_avatar, receiver_phone, call_type, duration}`.
  /// Note `type` is `'call'` here, not `'incoming_call'` - `action` is the
  /// actual signal field.
  static bool _isIncomingCallMessage(RemoteMessage message) =>
      message.data['action'] == 'incoming_call';

  /// Whether this push signals the other party ended/declined the call.
  /// Confirmed payload shape: `data: {action: 'call_end', type: 'call_end',
  /// session_id, ended_by, ended_by_name, duration, duration_seconds}`.
  static bool _isCallEndMessage(RemoteMessage message) =>
      message.data['action'] == 'call_end';

  /// Foreground: skip the generic notification entirely and go straight to
  /// the ringing screen + ringtone. The push already carries everything
  /// needed to render it (names, avatars, channel), so we build the session
  /// locally instead of round-tripping to `GET call/{id}` first.
  static void _handleIncomingCallForeground(RemoteMessage message) {
    final session = _buildSessionFromIncomingCallPush(message.data);
    if (session == null) {
      debugPrint("ℹ️ Incoming call push missing required fields; ignoring");
      return;
    }
    di<CallsCubit>().receiveIncomingCall(session);
  }

  /// Foreground: the other party ended the call - let the ringing/in-call
  /// screen react (stop the ringtone, leave the Agora channel, navigate
  /// back) instead of leaving it stuck.
  static void _handleCallEndForeground(RemoteMessage message) {
    final sessionId = _extractCallId(message.data['session_id']);
    if (sessionId == null) return;
    di<CallsCubit>().handleRemoteCallEnded(sessionId);
  }

  /// Public form of [_buildSessionFromIncomingCallPush], used for calls
  /// answered on the native ringing screen (their push data is kept in the
  /// CallKit `extra`).
  static CallSessionResponseModel? sessionFromPushData(
    Map<String, dynamic> data,
  ) => _buildSessionFromIncomingCallPush(data);

  /// Builds a [CallSessionResponseModel] directly from an incoming-call
  /// push payload. The Agora token isn't included in the push (it's only
  /// returned by `POST call/{id}/answer`), so it stays null until answered
  /// - fine, since the ringing screen never joins the channel itself.
  static CallSessionResponseModel? _buildSessionFromIncomingCallPush(
    Map<String, dynamic> data,
  ) {
    final sessionId = _extractCallId(data['session_id']);
    final callerId = _extractCallId(data['caller_id']);
    final receiverId = _extractCallId(data['receiver_id']);
    if (sessionId == null || callerId == null || receiverId == null) {
      return null;
    }

    final channel = data['channel'] as String?;
    final caller = UserModel(
      id: callerId,
      name: (data['caller_name'] as String?) ?? '',
      email: '',
      phone: (data['caller_phone'] as String?) ?? '',
      avatarUrl: data['caller_avatar'] as String?,
      isVerified: true,
    );
    final receiver = UserModel(
      id: receiverId,
      name: (data['receiver_name'] as String?) ?? '',
      email: '',
      phone: (data['receiver_phone'] as String?) ?? '',
      avatarUrl: data['receiver_avatar'] as String?,
      isVerified: true,
    );

    return CallSessionResponseModel(
      role: 'receiver',
      channel: channel,
      session: CallSessionModel(
        id: sessionId,
        callerId: callerId,
        receiverId: receiverId,
        type: data['call_type'] as String?,
        status: 'pending',
        agoraChannel: channel,
        caller: caller,
        receiver: receiver,
        // `duration` is 'open' or a number of minutes (`is_open` mirrors it).
        durationLimitMinutes:
            data['is_open'] == true || data['is_open'] == 'true'
            ? null
            : parseCallDurationLimit(data['duration']),
        reason: (data['reason'] as String?)?.trim().isEmpty ?? true
            ? null
            : (data['reason'] as String).trim(),
      ),
    );
  }

  /// Background/killed: show a distinct, high-priority ringing notification
  /// with a full-screen intent (Android) so it rings over the lock screen.
  /// Tapping it fetches the call and surfaces the ringing screen the same
  /// way the foreground path does.
  static Future<void> _showIncomingCallNotification(
    RemoteMessage message,
  ) async {
    final callId = _incomingCallId(message.data);
    if (callId == null) return;

    final callerName = message.data['caller_name'] ?? S.current.callerLabel;
    const notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        _incomingCallChannelId,
        'Incoming Calls',
        channelDescription: 'Rings for incoming SnapCalls calls.',
        importance: Importance.max,
        priority: Priority.max,
        category: AndroidNotificationCategory.call,
        fullScreenIntent: true,
        icon: '@drawable/ic_notification',
        enableLights: true,
        sound: RawResourceAndroidNotificationSound('ringtone'),
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        interruptionLevel: InterruptionLevel.timeSensitive,
      ),
    );

    try {
      await _localNotifications.show(
        _generateNotificationId(),
        S.current.incomingCallNotificationTitle,
        S.current.incomingCallNotificationBody(callerName),
        notificationDetails,
        payload: '$_incomingCallPayloadPrefix$callId',
      );
    } catch (e) {
      debugPrint("❌ Failed to show incoming call notification: $e");
    }
  }

  /// Fetches the full call session (channel/token/caller info live on the
  /// backend, not the push payload) then hands it to the app-wide
  /// [CallsCubit] so whichever listener is mounted can show the ringing UI.
  static Future<void> _fetchAndRingIncomingCall(int callId) async {
    try {
      final session = await di<CallRepository>().getCallDetails(callId);
      const ringingStatuses = {'pending', 'ringing', 'initiated'};
      if (!ringingStatuses.contains(session.status)) {
        debugPrint("ℹ️ Call $callId is ${session.status}; not ringing");
        return;
      }
      di<CallsCubit>().receiveIncomingCall(session);
    } catch (e) {
      debugPrint("❌ Failed to fetch incoming call $callId: $e");
    }
  }

  /// Get FCM token
  static Future<String?> getDeviceToken({int retries = 5}) async {
    try {
      debugPrint("🔑 Getting FCM token...");

      if (Platform.isIOS) await _waitForApnsToken();

      String? token;
      for (var i = 0; i < retries; i++) {
        try {
          token = await _messaging.getToken();
        } catch (e) {
          debugPrint("⚠️ getToken failed (attempt ${i + 1}): $e");
        }
        if (token != null) break;
        debugPrint("⚠️ Token is null, retrying in 2s... (attempt ${i + 1})");
        await Future.delayed(const Duration(seconds: 2));
      }

      if (token != null) {
        debugPrint("✅ Got FCM Token: ${token.substring(0, 30)}...");
        await CacheHelper.setSecuredString(CacheConstants.fcmToken, token);
        return token;
      } else {
        debugPrint("❌ Token still null after $retries attempts");
        return null;
      }
    } catch (e, st) {
      _logError("Get FCM Token failed", e, st);
      return null;
    }
  }

  /// Waits (up to ~10s) for iOS to hand Firebase the APNs device token.
  static Future<void> _waitForApnsToken() async {
    for (var i = 0; i < 20; i++) {
      final apns = await _messaging.getAPNSToken();
      if (apns != null) {
        debugPrint("🍎 APNs token ready");
        return;
      }
      await Future.delayed(const Duration(milliseconds: 500));
    }
    debugPrint(
      "⚠️ No APNs token after 10s - check the Push Notifications capability "
      "and that an APNs key is uploaded to Firebase.",
    );
  }

  /// Test FCM manually
  static Future<void> testFcm() async {
    debugPrint("🧪 Testing FCM manually...");
    final token = await CacheHelper.getSecuredString(CacheConstants.fcmToken);
    if (token != null) {
      debugPrint("🔑 Token: ${token.substring(0, 30)}...");
      debugPrint("📋 Full token: $token");
    } else {
      debugPrint("❌ No FCM token found");
    }
  }

  // ==================== Private Helper Methods ====================

  /// Test notification permissions
  static Future<void> _testNotificationPermissions() async {
    debugPrint("🧪 Testing notification permissions...");

    final settings = await _messaging.getNotificationSettings();
    debugPrint(
      "📋 Auth: ${settings.authorizationStatus}, "
      "Alert: ${settings.alert}, Badge: ${settings.badge}, Sound: ${settings.sound}",
    );

    // iOS APNS token
    if (Platform.isIOS) {
      final apnsToken = await _messaging.getAPNSToken();
      debugPrint("🍎 APNS Token: ${apnsToken?.substring(0, 20) ?? 'null'}...");
    }
  }

  /// Extract title from message
  static String _extractTitle(RemoteMessage message) =>
      message.data['title'] ??
      message.notification?.title ??
      S.current.newNotification;

  /// Extract body from message
  static String _extractBody(RemoteMessage message) =>
      message.data['message'] ??
      message.data['body'] ??
      message.notification?.body ??
      S.current.youHaveANewNotification;

  /// Extract and parse order ID
  static int? _extractOrderId(dynamic rawOrderId) {
    if (rawOrderId is int) return rawOrderId;
    if (rawOrderId is String) return int.tryParse(rawOrderId);
    return null;
  }

  /// Extract and parse call ID
  static int? _extractCallId(dynamic rawCallId) {
    if (rawCallId is int) return rawCallId;
    if (rawCallId is String) return int.tryParse(rawCallId);
    return null;
  }

  /// Generate unique notification ID
  static int _generateNotificationId() =>
      DateTime.now().millisecondsSinceEpoch.remainder(100000);

  /// Navigate to order details
  static void _navigateToOrderDetails(int orderId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigatorKey.currentState?.pushNamed(
        orderDetailsPageRoute,
        arguments: orderId,
      );
    });
  }

  /// Navigate to notifications list
  static void _navigateToNotifications() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigatorKey.currentState?.pushNamed(notificationsPageRoute);
    });
  }

  /// Log initialization info
  static void _logInit() {
    debugPrint("🚀 Starting FCM initialization...");
    debugPrint("📱 Platform: ${Platform.operatingSystem}");
    debugPrint("🔧 Debug mode: $kDebugMode");
  }

  /// Log message details
  static void _logMessage(RemoteMessage message, String type) {
    debugPrint("🔥🔥🔥 $type MESSAGE RECEIVED! 🔥🔥🔥");
    debugPrint("📩 ID: ${message.messageId}");
    debugPrint("📩 Data: ${message.data}");
    debugPrint("📩 Notification: ${message.notification?.toMap()}");
    debugPrint("📩 From: ${message.from}");
    debugPrint("📩 Sent: ${message.sentTime}");
  }

  /// Log permission results
  static void _logPermissionResult(NotificationSettings settings) {
    debugPrint(
      "📌 Permissions - Auth: ${settings.authorizationStatus}, "
      "Alert: ${settings.alert}, Badge: ${settings.badge}, Sound: ${settings.sound}",
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint("✅ Notification permissions granted");
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      debugPrint("⚠️ Provisional notification permissions granted");
    } else {
      debugPrint(
        "❌ Notification permissions denied: ${settings.authorizationStatus}",
      );
    }
  }

  /// Log and record errors
  static Future<void> _logError(
    String reason,
    dynamic error,
    StackTrace stackTrace,
  ) async {
    debugPrint("❌ $reason: $error");
    debugPrint("Stack trace: $stackTrace");
    await FirebaseCrashlytics.instance.recordError(
      error,
      stackTrace,
      reason: reason,
    );
  }
}
