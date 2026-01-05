import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/groups/data/models/group_model.dart';
import 'package:snapcalls_app/features/groups/data/models/group_member_model.dart';
import 'package:snapcalls_app/features/groups/data/models/start_group_call_response_model.dart';

part 'groups_state.freezed.dart';

@freezed
class GroupsState with _$GroupsState {
  const factory GroupsState.initial() = GroupsInitial;
  const factory GroupsState.loading() = GroupsLoading;
  const factory GroupsState.loaded({
    required List<GroupModel> groups,
    int? currentUserId,
  }) = GroupsLoaded;
  const factory GroupsState.error({required String message}) = GroupsError;

  // Add group states
  const factory GroupsState.addGroupLoading() = GroupsAddGroupLoading;
  const factory GroupsState.addGroupSuccess({
    required GroupModel group,
  }) = GroupsAddGroupSuccess;
  const factory GroupsState.addGroupError({required String message}) =
      GroupsAddGroupError;

  // Get single group states
  const factory GroupsState.getGroupLoading() = GroupsGetGroupLoading;
  const factory GroupsState.getGroupSuccess({
    required GroupModel group,
  }) = GroupsGetGroupSuccess;
  const factory GroupsState.getGroupError({required String message}) =
      GroupsGetGroupError;

  // Delete group states
  const factory GroupsState.deleteGroupLoading() = GroupsDeleteGroupLoading;
  const factory GroupsState.deleteGroupSuccess() = GroupsDeleteGroupSuccess;
  const factory GroupsState.deleteGroupError({required String message}) =
      GroupsDeleteGroupError;

  // Add member states
  const factory GroupsState.addMemberLoading() = GroupsAddMemberLoading;
  const factory GroupsState.addMemberSuccess({
    required GroupMemberModel member,
  }) = GroupsAddMemberSuccess;
  const factory GroupsState.addMemberError({required String message}) =
      GroupsAddMemberError;

  // Remove member states
  const factory GroupsState.removeMemberLoading() = GroupsRemoveMemberLoading;
  const factory GroupsState.removeMemberSuccess() = GroupsRemoveMemberSuccess;
  const factory GroupsState.removeMemberError({required String message}) =
      GroupsRemoveMemberError;

  // Start/End Group Call
  const factory GroupsState.startGroupCallLoading() =
      GroupsStartGroupCallLoading;
  const factory GroupsState.startGroupCallSuccess({
    required StartGroupCallResponseModel response,
  }) = GroupsStartGroupCallSuccess;
  const factory GroupsState.startGroupCallError({required String message}) =
      GroupsStartGroupCallError;

  const factory GroupsState.endGroupCallLoading() = GroupsEndGroupCallLoading;
  const factory GroupsState.endGroupCallSuccess() = GroupsEndGroupCallSuccess;
  const factory GroupsState.endGroupCallError({required String message}) =
      GroupsEndGroupCallError;
}
