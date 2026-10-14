import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/safety/data/models/blocked_user_model.dart';
import 'package:snapcalls_app/features/safety/data/models/report_request_body.dart';

/// Account deletion, reporting and blocking - required by App Store
/// Guidelines 5.1.1(v) (account deletion) and 1.2 (user-generated content).
class SafetyRepository {
  SafetyRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<void> deleteAccount() => _apiClient.deleteAccount();

  Future<void> report(ReportRequestBody body) => _apiClient.report(body);

  Future<void> blockUser(int userId) => _apiClient.blockUser(userId);

  Future<void> unblockUser(int userId) => _apiClient.unblockUser(userId);

  Future<List<BlockedUserModel>> getBlockedUsers() async =>
      BlockedUserModel.listFromResponse(await _apiClient.getBlockedUsers());
}
