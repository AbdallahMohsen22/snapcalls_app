import 'dart:async';
import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:snapcalls_app/core/config/app_config.dart';
import 'package:snapcalls_app/core/config/app_initializer.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/exceptions/exception_observer.dart';
import 'package:snapcalls_app/core/helpers/app_helper.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/service/fcm_service.dart';
import 'package:snapcalls_app/core/service/fcm_token_service.dart';
import 'package:snapcalls_app/core/services/battery_optimization_service.dart';
import 'package:snapcalls_app/core/services/callkit_service.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:snapcalls_app/core/utils/device_utils.dart';
import 'package:snapcalls_app/core/utils/logger.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/firebase_options.dart';
import 'package:snapcalls_app/material_app.dart';

void main() => runZonedGuarded(_runMyApp, _reportError);

Future<void> _runMyApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  //init Talker
  initTalker();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize FCM
  await FcmService.fcmInit();

  // Get stored FCM token (after fcmInit already tried to fetch one)
  await CacheHelper.getSecuredString(CacheConstants.fcmToken) ??
      FcmService.getDeviceToken();

  // Initialize App
  await AppInitializer(AppConfig.getInstance()).init();

  // Reliable fallback for incoming-call notification: polls for a pending
  // call directed at the current user, independent of whether the backend's
  // FCM push is configured correctly. No-ops until a user is logged in.
  di<CallsCubit>().startIncomingCallPolling();

  // Setup FCM token refresh callback after dependencies are initialized
  try {
    final fcmTokenService = di<FcmTokenService>();
    FcmService.onTokenRefreshCallback = (String newToken) async {
      await fcmTokenService.updateFcmTokenOnServerWithToken(newToken);
    };
    debugPrint("✅ FCM token refresh callback registered");
  } catch (e) {
    debugPrint("⚠️ Failed to register FCM token refresh callback: $e");
  }

  await CacheHelper.getAppLocale();

  // Decline / missed taps on the native ringing screen while the app is
  // closed (see CallKitService). Accept is picked up when the app opens.
  try {
    await FlutterCallkitIncoming.onBackgroundMessage(callKitBackgroundHandler);
  } catch (e) {
    debugPrint("⚠️ Failed to register CallKit background handler: $e");
  }

  final deviceId = await DeviceUtils.getDeviceId();
  logI("📱 Device ID: $deviceId");

  // Setup global Flutter error handling
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  final startWidget = await getMainView();

  runApp(
    MyApp(
      mainView: startWidget,
    ),
  );

  // Fired after the first frame rather than awaited above, so the OS
  // permission dialog doesn't delay the app's first paint. Android-only;
  // makes killed-app background calling more reliable on OEMs that
  // otherwise throttle the FCM background isolate.
  unawaited(BatteryOptimizationService.requestExemption());
}

void _reportError(Object error, StackTrace stackTrace) {
  logDartError(error, stackTrace);

  // Report error by Firebase Crashlytics
  FirebaseCrashlytics.instance.recordError(
    error,
    stackTrace,
    fatal: true,
    information: ["diagnostics", "version 1.0.0"],
  );
}
