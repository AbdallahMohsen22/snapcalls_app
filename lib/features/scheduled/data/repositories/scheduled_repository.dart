import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/scheduled/data/models/add_schedule_call_request_body.dart';
import 'package:snapcalls_app/features/scheduled/data/models/add_schedule_call_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart'
    show ScheduledCallModel;
import 'package:snapcalls_app/features/scheduled/data/models/update_scheduled_call_duration_request_body.dart';

class ScheduledRepository {
  final ApiClient _apiClient;

  ScheduledRepository(this._apiClient);

  Future<GetAllScheduledCallsResponseModel> getAllScheduledCalls(
    int page,
  ) async {
    final response = await _apiClient.getAllScheduledCalls(page);
    return response.acceptedCalls;
  }

  Future<AddScheduleCallResponseModel> scheduleCall(
    AddScheduleCallRequestBody requestBody,
  ) async {
    return await _apiClient.addScheduledCalls(requestBody);
  }

  Future<ScheduledCallModel> getScheduledCallDetails(int id) async {
    return await _apiClient.getScheduledCallDetails(id);
  }

  Future<AddScheduleCallResponseModel> acceptScheduledCall(int id) async {
    return await _apiClient.acceptScheduledCall(id);
  }

  Future<AddScheduleCallResponseModel> rejectScheduledCall(int id) async {
    return await _apiClient.rejectScheduledCall(id);
  }

  Future<AddScheduleCallResponseModel> updateScheduledCallDuration({
    required int id,
    required int durationMinutes,
  }) async {
    final requestBody = UpdateScheduledCallDurationRequestBody(
      durationMinutes: durationMinutes,
    );
    return await _apiClient.updateScheduledCallDuration(id, requestBody);
  }

  Future<AddScheduleCallResponseModel> cancelScheduledCall(int id) async {
    return await _apiClient.cancelScheduledCall(id);
  }

  Future<Map<String, dynamic>> getScheduledCallsCalendar() async {
    final response = await _apiClient.getScheduledCallsCalendar();
    return response.data;
  }
}
