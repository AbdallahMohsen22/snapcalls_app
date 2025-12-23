import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/calls/data/models/call_history_response_model.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/calls/data/models/start_call_session_request_body.dart';

class CallRepository {
  final ApiClient _apiClient;

  CallRepository(this._apiClient);

  Future<CallSessionResponseModel> startCallSession({
    int? scheduledCallId,
    int? receiverId,
    required String type, // 'video' or 'audio'
  }) async {
    final requestBody = StartCallSessionRequestBody(
      scheduledCallId: scheduledCallId,
      receiverId: receiverId,
      type: type,
    );
    return await _apiClient.startCallSession(requestBody);
  }

  Future<CallSessionResponseModel> endCallSession(int sessionId) async {
    return await _apiClient.endCallSession(sessionId);
  }

  Future<CallHistoryResponseModel> getCallHistory() async {
    return await _apiClient.getCallHistory();
  }

  Future<CallSessionResponseModel> getCallDetails(int sessionId) async {
    return await _apiClient.getCallDetails(sessionId);
  }
}

