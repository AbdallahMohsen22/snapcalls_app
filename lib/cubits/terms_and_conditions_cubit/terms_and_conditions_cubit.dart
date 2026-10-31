import 'package:snapcalls_app/generated/l10n.dart';
import 'package:snapcalls_app/core/utils/api_error_message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/features/settings/data/repos/settings_repository.dart';
import 'terms_and_conditions_state.dart';

class TermsAndConditionsCubit extends Cubit<TermsAndConditionsState> {
  TermsAndConditionsCubit() : super(const TermsAndConditionsState.initial());

  final SettingsRepository _settingsRepository = di<SettingsRepository>();

  Future<void> getTermsAndConditions() async {
    emit(const TermsAndConditionsState.loading());
    try {
      final response = await _settingsRepository.getTermsAndConditions();
      if (response.status == true && response.data != null) {
        emit(TermsAndConditionsState.success(response.data!));
      } else {
        emit(
          TermsAndConditionsState.error(
            response.message ?? S.current.somethingWentWrong,
          ),
        );
      }
    } on DioException catch (e) {
      final errorMessage = apiErrorMessage(e);
      emit(TermsAndConditionsState.error(errorMessage));
    } catch (e) {
      emit(TermsAndConditionsState.error(apiErrorMessage(e)));
    }
  }
}
