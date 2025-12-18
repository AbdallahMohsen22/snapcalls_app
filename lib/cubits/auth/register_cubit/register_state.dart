import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';

part 'register_state.freezed.dart';

@freezed
class RegisterState with _$RegisterState {
  const factory RegisterState.initial() = _Initial;
  const factory RegisterState.loading() = _Loading;
  const factory RegisterState.success({
    UserModel? user,
    String? token,
    String? message,
  }) = _Success;
  const factory RegisterState.error({
    required String message,
    Map<String, List<String>>? errors,
  }) = _Error;
}
