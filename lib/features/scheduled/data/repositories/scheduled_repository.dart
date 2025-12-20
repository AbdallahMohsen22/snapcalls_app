import 'package:injectable/injectable.dart';
import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';

class ScheduledRepository {
  final ApiClient _apiClient;

  ScheduledRepository(this._apiClient);

  Future<GetAllScheduledCallsResponseModel> getAllScheduledCalls(int page) async {
    return await _apiClient.getAllScheduledCalls(page);
  }
}
