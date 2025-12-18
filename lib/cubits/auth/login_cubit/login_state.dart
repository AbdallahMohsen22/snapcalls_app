import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.loading() = _Loading;
  const factory LoginState.success({
    required UserModel user,
    required String token,
  }) = _Success;
  const factory LoginState.error({
    required String message,
  }) = _Error;
}

