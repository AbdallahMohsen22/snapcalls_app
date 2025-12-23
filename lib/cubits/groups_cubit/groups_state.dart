import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/groups/data/models/group_model.dart';

part 'groups_state.freezed.dart';

@freezed
class GroupsState with _$GroupsState {
  const factory GroupsState.initial() = Initial;
  const factory GroupsState.loading() = Loading;
  const factory GroupsState.loaded({
    required List<GroupModel> groups,
  }) = Loaded;
  const factory GroupsState.error({required String message}) = Error;

  // Add group states
  const factory GroupsState.addGroupLoading() = AddGroupLoading;
  const factory GroupsState.addGroupSuccess({
    required GroupModel group,
  }) = AddGroupSuccess;
  const factory GroupsState.addGroupError({required String message}) = AddGroupError;

  // Get single group states
  const factory GroupsState.getGroupLoading() = GetGroupLoading;
  const factory GroupsState.getGroupSuccess({
    required GroupModel group,
  }) = GetGroupSuccess;
  const factory GroupsState.getGroupError({required String message}) = GetGroupError;

  // Delete group states
  const factory GroupsState.deleteGroupLoading() = DeleteGroupLoading;
  const factory GroupsState.deleteGroupSuccess() = DeleteGroupSuccess;
  const factory GroupsState.deleteGroupError({required String message}) = DeleteGroupError;

  // Add member states
  const factory GroupsState.addMemberLoading() = AddMemberLoading;
  const factory GroupsState.addMemberSuccess({
    required GroupModel group,
  }) = AddMemberSuccess;
  const factory GroupsState.addMemberError({required String message}) = AddMemberError;

  // Remove member states
  const factory GroupsState.removeMemberLoading() = RemoveMemberLoading;
  const factory GroupsState.removeMemberSuccess() = RemoveMemberSuccess;
  const factory GroupsState.removeMemberError({required String message}) = RemoveMemberError;
}

