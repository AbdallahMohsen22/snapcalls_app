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
            response.message ?? "Failed to fetch terms and conditions",
          ),
        );
      }
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load terms and conditions. Please try again.';
      emit(TermsAndConditionsState.error(errorMessage));
    } catch (e) {
      emit(TermsAndConditionsState.error(e.toString()));
    }
  }
}
