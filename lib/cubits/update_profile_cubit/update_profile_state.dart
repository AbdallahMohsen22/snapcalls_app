import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/settings/data/models/update_profile_response_model.dart';

part 'update_profile_state.freezed.dart';

@freezed
class UpdateProfileState with _$UpdateProfileState {
  const factory UpdateProfileState.initial() = _Initial;
  const factory UpdateProfileState.loading() = _Loading;
  const factory UpdateProfileState.success(
    UpdateProfileResponseModel response,
  ) = _Success;
  const factory UpdateProfileState.error(String message) = _Error;
}
