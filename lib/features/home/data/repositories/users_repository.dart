import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';

class UsersRepository {
  final ApiClient _apiClient;

  UsersRepository(this._apiClient);

  Future<GetAllUsersResponseModel> getAllUsers() async {
    return await _apiClient.getAllUsers();
  }
}


