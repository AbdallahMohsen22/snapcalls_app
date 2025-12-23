import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';

part 'users_state.freezed.dart';

@freezed
class UsersState with _$UsersState {
  const factory UsersState.initial() = Initial;
  const factory UsersState.loading() = Loading;
  const factory UsersState.loaded({
    required List<AllUsersModel> users,
  }) = Loaded;
  const factory UsersState.error({
    required String message,
  }) = Error;
}


