import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/features/safety/data/models/blocked_user_model.dart';
import 'package:snapcalls_app/features/safety/data/safety_repository.dart';

class BlockedUsersState {
  const BlockedUsersState({
    this.users = const [],
    this.isLoading = false,
    this.busyUserIds = const {},
  });

  final List<BlockedUserModel> users;
  final bool isLoading;

  /// Users with a block/unblock request in flight (disables their buttons).
  final Set<int> busyUserIds;

  Set<int> get blockedIds => {for (final u in users) u.id};

  bool isBlocked(int? userId) => userId != null && blockedIds.contains(userId);

  BlockedUsersState copyWith({
    List<BlockedUserModel>? users,
    bool? isLoading,
    Set<int>? busyUserIds,
  }) {
    return BlockedUsersState(
      users: users ?? this.users,
      isLoading: isLoading ?? this.isLoading,
      busyUserIds: busyUserIds ?? this.busyUserIds,
    );
  }
}

/// App-wide list of blocked users. Screens use it to hide blocked people and
/// to stop calling/messaging them; the backend enforces the same rule.
class BlockedUsersCubit extends Cubit<BlockedUsersState> {
  BlockedUsersCubit(this._repository) : super(const BlockedUsersState());

  final SafetyRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true));
    try {
      final users = await _repository.getBlockedUsers();
      emit(state.copyWith(users: users, isLoading: false));
    } catch (_) {
      // Keep what we had; the list is a convenience, the server enforces.
      emit(state.copyWith(isLoading: false));
    }
  }

  /// Returns null on success, or the error to show.
  Future<Object?> block(BlockedUserModel user) async {
    _setBusy(user.id, true);
    try {
      await _repository.blockUser(user.id);
      emit(
        state.copyWith(
          users: [...state.users.where((u) => u.id != user.id), user],
        ),
      );
      return null;
    } catch (e) {
      return e;
    } finally {
      _setBusy(user.id, false);
    }
  }

  /// Returns null on success, or the error to show.
  Future<Object?> unblock(int userId) async {
    _setBusy(userId, true);
    try {
      await _repository.unblockUser(userId);
      emit(
        state.copyWith(
          users: state.users.where((u) => u.id != userId).toList(),
        ),
      );
      return null;
    } catch (e) {
      return e;
    } finally {
      _setBusy(userId, false);
    }
  }

  /// Signed out / account deleted: forget the previous user's list.
  void clear() => emit(const BlockedUsersState());

  void _setBusy(int userId, bool busy) {
    final ids = {...state.busyUserIds};
    busy ? ids.add(userId) : ids.remove(userId);
    emit(state.copyWith(busyUserIds: ids));
  }
}
