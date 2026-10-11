import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:snapcalls_app/core/services/callkit_service.dart';
import 'package:snapcalls_app/features/auth/data/models/update_voip_token_request_body.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';

/// Mirrors the FCM token service, but for the iOS PushKit VoIP token. Posts to
/// a placeholder endpoint (see `ApiConstants.updateVoipTokenEndPoint`) that
/// doesn't exist on the backend yet - failures are caught and logged, never
/// thrown, so a missing endpoint can't break anything else in the app.
@lazySingleton
class VoipTokenService {
  final AuthRepository _authRepository;

  VoipTokenService(this._authRepository);

  Future<bool> updateVoipTokenOnServer() async {
    try {
      final isLoggedIn = await _authRepository.isLoggedIn();
      if (!isLoggedIn) return false;

      final token = await CallKitService.getVoipToken();
      if (token == null || token.isEmpty) return false;

      await _authRepository.updateVoipToken(
        UpdateVoipTokenRequestBody(voipToken: token),
      );
      debugPrint("✅ VoIP token updated on server");
      return true;
    } catch (e) {
      debugPrint(
        "⚠️ Failed to update VoIP token (backend endpoint may not exist yet): $e",
      );
      return false;
    }
  }
}
