import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/groups_cubit/groups_state.dart';
import 'package:snapcalls_app/features/groups/data/repositories/groups_repository.dart';

class GroupsCubit extends Cubit<GroupsState> {
  GroupsCubit() : super(const GroupsState.initial());

  final GroupsRepository _groupsRepository = di<GroupsRepository>();

  Future<void> getAllGroups({bool isRefresh = false}) async {
    if (state is Loading) return;

    if (!isRefresh) {
      emit(const GroupsState.loading());
    }

    try {
      final response = await _groupsRepository.getAllGroups();
      emit(GroupsState.loaded(groups: response.data));
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['message'] ??
          e.message ??
          'Failed to load groups. Please try again.';
      emit(GroupsState.error(message: errorMessage));
    } catch (e) {
      emit(GroupsState.error(message: e.toString()));
    }
  }

  Future<void> addGroup({
    required String name,
    String? description,
  }) async {
    emit(const GroupsState.addGroupLoading());

    try {
      final response = await _groupsRepository.addGroup(
        name: name,
        description: description,
      );
      emit(GroupsState.addGroupSuccess(group: response));
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['message'] ??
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
      final errorMessage = e.response?.data?['message'] ??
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
      final errorMessage = e.response?.data?['message'] ??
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
      emit(GroupsState.addMemberSuccess(group: response));
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['message'] ??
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
      final errorMessage = e.response?.data?['message'] ??
          e.message ??
          'Failed to remove member. Please try again.';
      emit(GroupsState.removeMemberError(message: errorMessage));
    } catch (e) {
      emit(GroupsState.removeMemberError(message: e.toString()));
    }
  }
}

