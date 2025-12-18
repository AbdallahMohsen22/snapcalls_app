import 'dart:async';
import 'dart:ui';

import 'package:snapcalls_app/core/config/app_config.dart';
import 'package:snapcalls_app/core/config/app_initializer.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/exceptions/exception_observer.dart';
import 'package:snapcalls_app/core/helpers/app_helper.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/service/fcm_service.dart';
import 'package:snapcalls_app/core/service/fcm_token_service.dart';
import 'package:snapcalls_app/core/utils/device_utils.dart';
import 'package:snapcalls_app/core/utils/logger.dart';
import 'package:snapcalls_app/firebase_options.dart';
import 'package:snapcalls_app/material_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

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

  final currentLocale = await CacheHelper.getAppLocale();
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
