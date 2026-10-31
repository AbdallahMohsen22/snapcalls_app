import 'package:snapcalls_app/generated/l10n.dart';
import 'package:snapcalls_app/core/utils/api_error_message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/features/settings/data/repos/settings_repository.dart';
import 'privacy_policy_state.dart';

class PrivacyPolicyCubit extends Cubit<PrivacyPolicyState> {
  PrivacyPolicyCubit() : super(const PrivacyPolicyState.initial());

  final SettingsRepository _settingsRepository = di<SettingsRepository>();

  Future<void> getPrivacyPolicy() async {
    emit(const PrivacyPolicyState.loading());
    try {
      final response = await _settingsRepository.getPrivacyPolicy();
      if (response.status == true && response.data != null) {
        emit(PrivacyPolicyState.success(response.data!));
      } else {
        emit(
          PrivacyPolicyState.error(
            response.message ?? S.current.somethingWentWrong,
          ),
        );
      }
    } on DioException catch (e) {
      final errorMessage = apiErrorMessage(e);
      emit(PrivacyPolicyState.error(errorMessage));
    } catch (e) {
      emit(PrivacyPolicyState.error(apiErrorMessage(e)));
    }
  }
}
