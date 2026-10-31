import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:snapcalls_app/core/service/session_data.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/generated/l10n.dart';
import 'package:toastification/toastification.dart';

/// Handles an expired or invalid access token (HTTP 401 / "Unauthenticated.").
///
/// Called from the Dio error interceptor. It clears the local session once,
/// sends the user to the login screen and tells them why, no matter how many
/// requests fail with 401 at the same time.
class SessionExpiredHandler {
  SessionExpiredHandler._();

  static bool _isHandling = false;

  /// Endpoints where a 401 means "wrong credentials" or is already part of
  /// signing out, so it must not trigger the redirect.
  static const Set<String> _ignoredPaths = {
    ApiConstants.loginEndPoint,
    ApiConstants.registerEndPoint,
    ApiConstants.logoutEndPoint,
  };

  /// True when [error] means the stored token is no longer accepted.
  static bool isUnauthenticated(DioException error) {
    if (error.response?.statusCode == 401) return true;
    final data = error.response?.data;
    if (data is Map && data['message'] is String) {
      final message = (data['message'] as String).trim().toLowerCase();
      return message == 'unauthenticated.' || message == 'unauthenticated';
    }
    return false;
  }

  /// True when the failed request should send the user back to login.
  static bool shouldHandle(DioException error) {
    if (!isUnauthenticated(error)) return false;
    final path = error.requestOptions.path.replaceFirst(RegExp('^/+'), '');
    if (_ignoredPaths.contains(path)) return false;
    // Only a request that actually carried a token can have an expired one.
    final auth = error.requestOptions.headers['Authorization'];
    return auth is String && auth.trim().isNotEmpty;
  }

  static Future<void> handle() async {
    if (_isHandling) return;
    _isHandling = true;
    try {
      await di<AuthRepository>().clearUserData();
      await CacheHelper.removeSecuredData(CacheConstants.fcmToken);
      await CacheHelper.removeData(CacheConstants.rememberMe);

      final navigator = navigatorKey.currentState;
      final context = navigatorKey.currentContext;
      if (navigator == null || context == null || !context.mounted) return;

      SessionData.clear(context);

      unawaited(
        navigator.pushNamedAndRemoveUntil(loginPageRoute, (route) => false),
      );

      final ctx = navigatorKey.currentContext;
      if (ctx != null && ctx.mounted) {
        ctx.defaultSnackBar(
          title: S.of(ctx).sessionExpiredTitle,
          description: S.of(ctx).sessionExpiredMessage,
          type: ToastificationType.warning,
        );
      }
    } on Object catch (e) {
      debugPrint('SessionExpiredHandler failed: $e');
    } finally {
      // Let a later expiry (after the user signs in again) be handled too.
      Future.delayed(const Duration(seconds: 2), () => _isHandling = false);
    }
  }
}
