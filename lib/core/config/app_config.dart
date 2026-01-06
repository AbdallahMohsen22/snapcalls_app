import 'dart:ui';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:universal_platform/universal_platform.dart';

class AppConfig extends ApplicationConfig {
  factory AppConfig.getInstance() {
    return _instance;
  }

  AppConfig._();

  static final AppConfig _instance = AppConfig._();

  @override
  Future<void> config() async {
    try {
      Bloc.observer = appCubitObserver;

      // Setup HydratedStorage
      HydratedBloc.storage = await HydratedStorage.build(
        storageDirectory: UniversalPlatform.isWeb
            ? HydratedStorageDirectory.web
            : HydratedStorageDirectory((await getTemporaryDirectory()).path),
      );

      // Initialize Hive
      await HiveFactory.create();

      // Initialize screen size utility
      await ScreenUtil.ensureScreenSize();

      // Configure dependencies
      await configureDependencies();

      // Set error widget builder
      //
      // NOTE:
      // Do NOT use `S.current` here. This builder can be invoked before
      // localization delegates are initialized, which would cause the
      // "No instance of S was loaded" assertion at app launch.
      ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
        FirebaseCrashlytics.instance.recordError(
          errorDetails.exception,
          errorDetails.stack,
          reason: 'UI build error',
        );

        return Material(
          color: Colors.white,
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(20.r),
                child: Text(
                  'Something went wrong\n${errorDetails.exception}',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.sp, color: Colors.red),
                ),
              ),
            ),
          ),
        );
      };

      // Set Flutter error handling
      FlutterError.onError = (FlutterErrorDetails details) {
        logFlutterError(details);

        FirebaseCrashlytics.instance.recordError(
          details.exception,
          details.stack,
          fatal: true,
          reason: details.summary,
          information: ["Flutter Error"],
        );
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };
      if (UniversalPlatform.isAndroid) {
        await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
          true,
        );
        try {
          await FirebaseResources().android();
        } catch (e) {
          logE("Failed to initialize Firebase Messaging for Android: $e");
        }
      } else if (UniversalPlatform.isIOS) {
        await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
          true,
        );
        try {
          await FirebaseResources().ios();
        } catch (e) {
          logE("Failed to initialize Firebase Messaging for iOS: $e");
        }
      }
    } catch (e) {
      logE("Error during app configuration: $e");
      rethrow;
    }
  }
}
