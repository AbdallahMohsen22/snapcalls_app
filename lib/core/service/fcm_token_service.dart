import 'package:injectable/injectable.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/auth/data/models/update_fcm_token_request_body.dart';
import 'package:flutter/foundation.dart';

@lazySingleton
class FcmTokenService {
  final AuthRepository _authRepository;

  FcmTokenService(this._authRepository);

  /// Update FCM token on the server
  /// Returns true if successful, false otherwise
  Future<bool> updateFcmTokenOnServer() async {
    try {
      // Check if user is logged in
      final isLoggedIn = await _authRepository.isLoggedIn();
      if (!isLoggedIn) {
        debugPrint("ℹ️ User not logged in, skipping FCM token update");
        return false;
      }

      // Get FCM token from secure storage
      final fcmToken = await CacheHelper.getSecuredString(
        CacheConstants.fcmToken,
      );

      if (fcmToken == null || fcmToken.isEmpty) {
        debugPrint("⚠️ FCM token not available, skipping update");
        return false;
      }

      debugPrint("🔄 Updating FCM token on server...");

      // Create request body
      final requestBody = UpdateFCMTokenRequestBody(fcmToken: fcmToken);

      // Call API to update FCM token
      final response = await _authRepository.updateFcmToken(requestBody);

      debugPrint("✅ FCM token updated successfully: ${response.message}");
      return true;
    } catch (e, stackTrace) {
      debugPrint("❌ Failed to update FCM token: $e");
      debugPrint("Stack trace: $stackTrace");
      return false;
    }
  }

  /// Update FCM token on server with a specific token
  Future<bool> updateFcmTokenOnServerWithToken(String token) async {
    try {
      // Check if user is logged in
      final isLoggedIn = await _authRepository.isLoggedIn();
      if (!isLoggedIn) {
        debugPrint("ℹ️ User not logged in, skipping FCM token update");
        return false;
      }

      if (token.isEmpty) {
        debugPrint("⚠️ FCM token is empty, skipping update");
        return false;
      }

      debugPrint("🔄 Updating FCM token on server with new token...");

      // Create request body
      final requestBody = UpdateFCMTokenRequestBody(fcmToken: token);

      // Call API to update FCM token
      final response = await _authRepository.updateFcmToken(requestBody);

      debugPrint("✅ FCM token updated successfully: ${response.message}");
      return true;
    } catch (e, stackTrace) {
      debugPrint("❌ Failed to update FCM token: $e");
      debugPrint("Stack trace: $stackTrace");
      return false;
    }
  }
}

