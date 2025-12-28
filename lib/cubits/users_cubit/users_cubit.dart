import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/users_cubit/users_state.dart';
import 'package:snapcalls_app/features/home/data/repositories/users_repository.dart';

class UsersCubit extends Cubit<UsersState> {
  UsersCubit() : super(const UsersState.initial());

  final UsersRepository _usersRepository = di<UsersRepository>();

  Future<void> getAllUsers({bool isRefresh = false}) async {
    if (state is Loading) return;

    if (!isRefresh) {
      emit(const UsersState.loading());
    }

    try {
      final response = await _usersRepository.getAllUsers();
      emit(UsersState.loaded(users: response.users));
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['message'] ??
          e.message ??
          'Failed to load users. Please try again.';
      emit(UsersState.error(message: errorMessage));
    } catch (e,stackTrace) {
      log(e.toString());
      log(stackTrace.toString());
      emit(UsersState.error(message: e.toString()));
    }
  }
}


