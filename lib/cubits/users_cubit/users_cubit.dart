import 'package:snapcalls_app/core/utils/api_error_message.dart';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_state.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';
import 'package:snapcalls_app/features/home/data/repositories/users_repository.dart';

class UsersCubit extends Cubit<UsersState> {
  UsersCubit() : super(const UsersState.initial());

  final UsersRepository _usersRepository = di<UsersRepository>();
  List<AllUsersModel> _allUsers = [];

  /// Every loaded user, regardless of the current search filter.
  List<AllUsersModel> get allUsers => List.unmodifiable(_allUsers);

  /// Bumped by [reset]; stale responses from a previous session are ignored.
  int _generation = 0;

  /// Drops the users loaded for the previous session.
  void reset() {
    _generation++;
    _allUsers = [];
    if (!isClosed) emit(const UsersState.initial());
  }

  Future<void> getAllUsers({bool isRefresh = false}) async {
    if (state is Loading) return;
    final generation = _generation;
    bool stale() => generation != _generation || isClosed;

    if (!isRefresh) {
      emit(const UsersState.loading());
    }

    try {
      final response = await _usersRepository.getAllUsers();
      if (stale()) return;
      _allUsers = response.users;
      emit(UsersState.loaded(users: _allUsers));
    } on DioException catch (e) {
      if (stale()) return;
      final errorMessage = apiErrorMessage(e);
      emit(UsersState.error(message: errorMessage));
    } catch (e, stackTrace) {
      if (stale()) return;
      log(e.toString());
      log(stackTrace.toString());
      emit(UsersState.error(message: apiErrorMessage(e)));
    }
  }

  void searchUsers(String query) {
    if (query.isEmpty) {
      emit(UsersState.loaded(users: _allUsers));
      return;
    }

    final filtered = _allUsers.where((user) {
      final name = user.name?.toLowerCase() ?? "";
      final phone = user.phone ?? "";
      return name.contains(query.toLowerCase()) || phone.contains(query);
    }).toList();

    emit(UsersState.loaded(users: filtered));
  }
}
