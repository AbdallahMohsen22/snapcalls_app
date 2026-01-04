import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/settings/data/models/privacy_policy_response_model.dart';

part 'privacy_policy_state.freezed.dart';

@freezed
class PrivacyPolicyState with _$PrivacyPolicyState {
  const factory PrivacyPolicyState.initial() = _Initial;
  const factory PrivacyPolicyState.loading() = _Loading;
  const factory PrivacyPolicyState.success(PrivacyPolicyData data) = _Success;
  const factory PrivacyPolicyState.error(String message) = _Error;
}
