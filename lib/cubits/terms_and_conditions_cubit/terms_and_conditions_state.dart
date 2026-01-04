import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/settings/data/models/terms_and_conditions_response_model.dart';

part 'terms_and_conditions_state.freezed.dart';

@freezed
class TermsAndConditionsState with _$TermsAndConditionsState {
  const factory TermsAndConditionsState.initial() = _Initial;
  const factory TermsAndConditionsState.loading() = _Loading;
  const factory TermsAndConditionsState.success(TermsAndConditionsData data) =
      _Success;
  const factory TermsAndConditionsState.error(String message) = _Error;
}
