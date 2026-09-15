import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/groups_cubit/groups_state.dart';
import 'package:snapcalls_app/features/groups/data/models/group_model.dart';
import 'package:snapcalls_app/features/groups/data/repositories/groups_repository.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';

class GroupsCubit extends Cubit<GroupsState> {
  GroupsCubit() : super(const GroupsState.initial());

  final GroupsRepository _groupsRepository = di<GroupsRepository>();
  final AuthRepository _authRepository = di<AuthRepository>();

  Future<void> getAllGroups({bool isRefresh = false}) async {
    if (state is GroupsLoading) return;

    if (!isRefresh) {
      emit(const GroupsState.loading());
    }

    try {
      final response = await _groupsRepository.getAllGroups();
      final user = await _authRepository.getUserData();
      emit(
        GroupsState.loaded(
          groups: response,
          currentUserId: user?.id,
        ),
      );
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load groups. Please try again.';
      emit(GroupsState.error(message: errorMessage));
    } catch (e) {
      emit(GroupsState.error(message: e.toString()));
    }
  }

  Future<void> addGroup({
    required String name,
    required String description,
  }) async {
    emit(const GroupsState.addGroupLoading());

    try {
      final response = await _groupsRepository.addGroup(
        name: name,
        description: description,
      );

      // Construct a GroupModel from the response
      // We assume empty members for now or we might need to fetch the group details
      final group = GroupModel(
        id: response.id!,
        name: response.name ?? name,
        description: response.description ?? description,
        ownerId:
            response.ownerId ??
            0, // Fallback, should come from response or current user
        createdAt: response.createdAt,
        updatedAt: response.updatedAt,
        members: [], // Initially empty or containing creator
      );

      emit(GroupsState.addGroupSuccess(group: group));
      // Refresh list to be sure
      await getAllGroups(isRefresh: true);
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to add group. Please try again.';
      emit(GroupsState.addGroupError(message: errorMessage));
    } catch (e) {
      emit(GroupsState.addGroupError(message: e.toString()));
    }
  }

  Future<void> getGroup(int id) async {
    emit(const GroupsState.getGroupLoading());

    try {
      final response = await _groupsRepository.getGroup(id);
      emit(GroupsState.getGroupSuccess(group: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load group. Please try again.';
      emit(GroupsState.getGroupError(message: errorMessage));
    } catch (e) {
      emit(GroupsState.getGroupError(message: e.toString()));
    }
  }

  Future<void> deleteGroup(int id) async {
    emit(const GroupsState.deleteGroupLoading());

    try {
      await _groupsRepository.deleteGroup(id);
      emit(const GroupsState.deleteGroupSuccess());
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to delete group. Please try again.';
      emit(GroupsState.deleteGroupError(message: errorMessage));
    } catch (e) {
      emit(GroupsState.deleteGroupError(message: e.toString()));
    }
  }

  Future<void> addGroupMember({
    required int groupId,
    required int userId,
  }) async {
    emit(const GroupsState.addMemberLoading());

    try {
      final response = await _groupsRepository.addGroupMember(
        groupId: groupId,
        userId: userId,
      );
      emit(GroupsState.addMemberSuccess(member: response));
      // Refresh list to show new member count/list
      await getAllGroups(isRefresh: true);
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to add member. Please try again.';
      emit(GroupsState.addMemberError(message: errorMessage));
    } catch (e) {
      emit(GroupsState.addMemberError(message: e.toString()));
    }
  }

  Future<void> removeGroupMember({
    required int groupId,
    required int userId,
  }) async {
    emit(const GroupsState.removeMemberLoading());

    try {
      await _groupsRepository.removeGroupMember(
        groupId: groupId,
        userId: userId,
      );
      emit(const GroupsState.removeMemberSuccess());
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to remove member. Please try again.';
      emit(GroupsState.removeMemberError(message: errorMessage));
    } catch (e) {
      emit(GroupsState.removeMemberError(message: e.toString()));
    }
  }

  Future<void> startGroupCall(int groupId) async {
    emit(const GroupsState.startGroupCallLoading());

    try {
      final response = await _groupsRepository.startGroupCall(groupId);
      emit(GroupsState.startGroupCallSuccess(response: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to start call. Please try again.';
      emit(GroupsState.startGroupCallError(message: errorMessage));
      await getAllGroups(isRefresh: true);
    } catch (e) {
      emit(GroupsState.startGroupCallError(message: e.toString()));
      await getAllGroups(isRefresh: true);
    }
  }

  Future<void> endGroupCall(int callId) async {
    emit(const GroupsState.endGroupCallLoading());

    try {
      await _groupsRepository.endGroupCall(callId);
      emit(const GroupsState.endGroupCallSuccess());
      await getAllGroups(isRefresh: true);
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to end call. Please try again.';
      emit(GroupsState.endGroupCallError(message: errorMessage));
    } catch (e) {
      emit(GroupsState.endGroupCallError(message: e.toString()));
    }
  }
}
