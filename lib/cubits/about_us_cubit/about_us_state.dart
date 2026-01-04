import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/settings/data/models/about_us_response_model.dart';

part 'about_us_state.freezed.dart';

@freezed
class AboutUsState with _$AboutUsState {
  const factory AboutUsState.initial() = _Initial;
  const factory AboutUsState.loading() = _Loading;
  const factory AboutUsState.success(AboutUsData data) = _Success;
  const factory AboutUsState.error(String message) = _Error;
}
