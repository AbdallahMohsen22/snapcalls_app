import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/calls/data/models/call_history_response_model.dart';
import 'package:snapcalls_app/features/groups/data/models/add_group_member_request_body.dart';
import 'package:snapcalls_app/features/groups/data/models/add_group_request_body.dart';
import 'package:snapcalls_app/features/groups/data/models/add_group_response_model.dart';
import 'package:snapcalls_app/features/groups/data/models/group_call_model.dart';
import 'package:snapcalls_app/features/groups/data/models/group_member_model.dart';
import 'package:snapcalls_app/features/groups/data/models/group_model.dart';
import 'package:snapcalls_app/features/groups/data/models/start_group_call_response_model.dart';

class GroupsRepository {
  final ApiClient _apiClient;

  GroupsRepository(this._apiClient);

  Future<List<GroupModel>> getAllGroups() async {
    return await _apiClient.getAllGroups();
  }

  Future<AddGroupResponseModel> addGroup({
    required String name,
    required String description,
  }) async {
    final requestBody = AddGroupRequestBody(
      name: name,
      description: description,
    );
    return await _apiClient.addGroup(requestBody);
  }

  Future<GroupModel> getGroup(int id) async {
    return await _apiClient.getGroup(id);
  }

  Future<void> deleteGroup(int id) async {
    return await _apiClient.deleteGroup(id);
  }

  Future<GroupMemberModel> addGroupMember({
    required int groupId,
    required int userId,
  }) async {
    final requestBody = AddGroupMemberRequestBody(userId: userId);
    return await _apiClient.addGroupMember(groupId, requestBody);
  }

  Future<void> removeGroupMember({
    required int groupId,
    required int userId,
  }) async {
    return await _apiClient.removeGroupMember(groupId, userId);
  }

  Future<StartGroupCallResponseModel> startGroupCall(int groupId) async {
    return await _apiClient.startGroupCall(groupId);
  }

  Future<GroupCallModel> endGroupCall(int callId) async {
    return await _apiClient.endGroupCall(callId);
  }

  Future<CallHistoryResponseModel> getAllGroupCalls() async {
    return await _apiClient.getAllGroupCalls();
  }
}
