import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_callkit_incoming/entities/entities.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:snapcalls_app/core/constants/api_constants.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:uuid/uuid.dart';

/// Native incoming-call UI (`flutter_callkit_incoming`).
///
/// * **Android** – when the app is in the background or closed, an
///   incoming-call push shows the plugin's full-screen ringing screen (over
///   the lock screen) or a heads-up call notification with Accept / Decline,
///   like a normal phone call. See [showIncomingCall].
/// * **iOS** – CallKit is reported natively from the PushKit VoIP push in
///   `ios/Runner/AppDelegate.swift` (Apple only allows that path when the app
///   is closed). This class ends those calls and reads the VoIP token.
///
/// Answer/decline taps are handled in two places:
/// * app running → `FlutterCallkitIncoming.onEvent` in `material_app.dart`;
/// * app closed  → [callKitBackgroundHandler] (decline/timeout) and
///   [takeAnsweredCall] once the app has opened (accept).
class CallKitService {
  CallKitService._();

  static const _uuid = Uuid();

  /// How long the native screen rings before it becomes a missed call.
  static const ringDuration = Duration(seconds: 45);

  /// Maps our backend's integer session ids to the UUID string CallKit
  /// requires, so the rest of the app can keep working with plain ints.
  static final Map<int, String> _sessionIdToCallKitId = {};

  static String callKitIdFor(int sessionId) =>
      _sessionIdToCallKitId.putIfAbsent(sessionId, _uuid.v4);

  static int? sessionIdFromExtra(Map<String, dynamic>? extra) {
    final raw = extra?['sessionId'] ?? extra?['session_id'];
    if (raw is int) return raw;
    if (raw is String) return int.tryParse(raw);
    return null;
  }

  static String? _avatarUrl(Object? avatar) {
    if (avatar is! String || avatar.isEmpty) return null;
    return avatar.startsWith('http')
        ? avatar
        : 'https://snapcall.coddiv.com/$avatar';
  }

  /// Shows the native ringing UI for an incoming-call push
  /// (`action: incoming_call`). Android only; returns false when it could
  /// not be shown so the caller can fall back to a plain notification.
  ///
  /// Runs in the FCM background isolate, so it relies on `S.current` being
  /// loaded there (see the FCM background handler).
  static Future<bool> showIncomingCall(Map<String, dynamic> data) async {
    if (!Platform.isAndroid) return false;
    final sessionId = sessionIdFromExtra(data);
    if (sessionId == null) return false;

    // Already ringing (duplicate push) → don't stack a second screen.
    final active = await _activeCallsSafe();
    if (active.any((c) => sessionIdFromExtra(c.extra) == sessionId)) {
      return true;
    }

    final tr = S.current;
    final isVideo = data['call_type'] == 'video';
    final callerName = (data['caller_name'] as String?)?.trim();
    final reason = (data['reason'] as String?)?.trim();

    final params = CallKitParams(
      id: callKitIdFor(sessionId),
      nameCaller: (callerName == null || callerName.isEmpty)
          ? tr.callerLabel
          : callerName,
      appName: 'SnapCalls',
      avatar: _avatarUrl(data['caller_avatar']),
      // Second line on the ringing screen: the call's reason if there is
      // one, otherwise "Incoming voice/video call".
      handle: (reason != null && reason.isNotEmpty)
          ? reason
          : (isVideo ? tr.incomingVideoCall : tr.incomingVoiceCall),
      type: isVideo ? 1 : 0,
      duration: ringDuration.inMilliseconds,
      missedCallNotification: NotificationParams(
        showNotification: true,
        isShowCallback: false,
        subtitle: tr.missedCallTitle,
      ),
      // Everything from the push, so the answered call keeps its duration
      // limit and reason even if the app was closed.
      extra: <String, dynamic>{
        ...data.map((k, v) => MapEntry(k, v?.toString())),
        'sessionId': sessionId.toString(),
      },
      android: AndroidParams(
        isCustomNotification: true,
        isShowLogo: false,
        isShowFullLockedScreen: true,
        isImportant: true,
        ringtonePath: 'ringtone',
        backgroundColor: '#0A0E27',
        actionColor: '#4FC3F7',
        textColor: '#FFFFFF',
        incomingCallNotificationChannelName: tr.incomingCallNotificationTitle,
        missedCallNotificationChannelName: tr.missedCallTitle,
        textAccept: tr.accept,
        textDecline: tr.callDecline,
      ),
      ios: const IOSParams(handleType: 'generic', supportsVideo: true),
    );

    try {
      await FlutterCallkitIncoming.showCallkitIncoming(params);
      return true;
    } on Object catch (e) {
      debugPrint('⚠️ CallKitService: could not show incoming call: $e');
      return false;
    }
  }

  /// Tells the native UI the call is resolved (answered here, rejected,
  /// ended by the caller) so it stops ringing.
  static Future<void> endCall(int sessionId) async {
    try {
      final callKitId = _sessionIdToCallKitId.remove(sessionId);
      if (callKitId != null) {
        await FlutterCallkitIncoming.endCall(callKitId);
      }
      // Calls shown from another isolate (FCM background) or reported
      // natively from a VoIP push (AppDelegate.swift) aren't in our map -
      // find them by the sessionId stored in `extra`.
      for (final call in await _activeCallsSafe()) {
        if (sessionIdFromExtra(call.extra) == sessionId) {
          await FlutterCallkitIncoming.endCall(call.id);
        }
      }
    } on Object catch (e) {
      debugPrint('⚠️ CallKitService: failed to end call: $e');
    }
  }

  /// A call the user answered from the native screen while the app was
  /// closed: returns its push data (with `sessionId`) once, or null.
  /// Call when the main screen is ready to show the call.
  static Future<Map<String, dynamic>?> takeAnsweredCall() async {
    for (final call in await _activeCallsSafe()) {
      final sessionId = sessionIdFromExtra(call.extra);
      if (call.isAccepted && sessionId != null) {
        return {...?call.extra, 'sessionId': sessionId};
      }
    }
    return null;
  }

  /// Android 14+ needs the user to allow full-screen call alerts, otherwise
  /// the ringing screen only shows as a notification on the lock screen.
  static Future<void> ensureAndroidCallPermissions() async {
    if (!Platform.isAndroid) return;
    try {
      await FlutterCallkitIncoming.requestNotificationPermission({
        'title': S.current.notificationPermissionTitle,
        'rationaleMessagePermission': S.current.callNotificationRationale,
        'postNotificationMessageRequired':
            S.current.callNotificationRationale,
      });
      if (!await FlutterCallkitIncoming.canUseFullScreenIntent()) {
        await FlutterCallkitIncoming.requestFullIntentPermission();
      }
    } on Object catch (e) {
      debugPrint('⚠️ CallKitService: permission request failed: $e');
    }
  }

  static Future<List<CallKitParams>> _activeCallsSafe() async {
    try {
      return await FlutterCallkitIncoming.activeCalls();
    } on Object catch (_) {
      return const [];
    }
  }

  /// Fetches the current VoIP push token, or null if none/not iOS.
  static Future<String?> getVoipToken() async {
    if (!Platform.isIOS) return null;
    try {
      return await FlutterCallkitIncoming.getDevicePushTokenVoIP();
    } on Object catch (e) {
      debugPrint('⚠️ CallKitService: failed to read VoIP token: $e');
      return null;
    }
  }

  /// Tells the backend the call is over (declined / not answered) from a
  /// background isolate, where the app's DI and Dio aren't set up.
  static Future<void> endCallOnServer(int sessionId) async {
    try {
      final token = await CacheHelper.getSecuredString(
        CacheConstants.userAccessTokenKey,
      );
      if (token == null || token.isEmpty) return;
      await Dio(
        BaseOptions(
          baseUrl: ApiConstants.apiBaseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {
            'Accept': 'application/json',
            'Accept-Language': await CacheHelper.getAppLang(),
            'Authorization': 'Bearer $token',
          },
        ),
      ).post<dynamic>('call/$sessionId/end');
    } on Object catch (e) {
      debugPrint('⚠️ CallKitService: could not end call $sessionId: $e');
    }
  }
}

/// Native call-screen actions while the app is closed (no Flutter UI is
/// listening). Registered in `main()` via
/// `FlutterCallkitIncoming.onBackgroundMessage`.
///
/// * Decline / not answered → end the call on the server so the caller
///   stops ringing right away.
/// * Accept → nothing here: the plugin opens the app, and the main screen
///   picks the call up with [CallKitService.takeAnsweredCall].
@pragma('vm:entry-point')
Future<void> callKitBackgroundHandler(CallEvent event) async {
  WidgetsFlutterBinding.ensureInitialized();
  switch (event) {
    case CallEventActionCallDecline(:final callKitParams):
      final id = CallKitService.sessionIdFromExtra(callKitParams.extra);
      if (id != null) await CallKitService.endCallOnServer(id);
    case CallEventActionCallTimeout():
      // Only the CallKit id is provided; the server times the call out on
      // its own and the plugin already posts the missed-call notification.
      break;
    default:
      break;
  }
}
