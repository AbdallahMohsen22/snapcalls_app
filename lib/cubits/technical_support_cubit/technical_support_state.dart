import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/settings/data/models/technical_support_response_model.dart';

part 'technical_support_state.freezed.dart';

@freezed
class TechnicalSupportState with _$TechnicalSupportState {
  const factory TechnicalSupportState.initial() = _Initial;
  const factory TechnicalSupportState.loading() = _Loading;
  const factory TechnicalSupportState.success(TechnicalSupportData data) =
      _Success;
  const factory TechnicalSupportState.error(String message) = _Error;

  const factory TechnicalSupportState.contactUsLoading() = _ContactUsLoading;
  const factory TechnicalSupportState.contactUsSuccess(String message) =
      _ContactUsSuccess;
  const factory TechnicalSupportState.contactUsError(String message) =
      _ContactUsError;
}
