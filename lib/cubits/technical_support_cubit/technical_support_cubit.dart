import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/features/settings/data/repos/settings_repository.dart';
import 'technical_support_state.dart';

class TechnicalSupportCubit extends Cubit<TechnicalSupportState> {
  TechnicalSupportCubit() : super(const TechnicalSupportState.initial());

  final SettingsRepository _settingsRepository = di<SettingsRepository>();

  Future<void> getTechnicalSupport() async {
    emit(const TechnicalSupportState.loading());
    try {
      final response = await _settingsRepository.getTechnicalSupport();
      if (response.status == true && response.data != null) {
        emit(TechnicalSupportState.success(response.data!));
      } else {
        emit(
          TechnicalSupportState.error(
            response.message ?? "Failed to fetch technical support",
          ),
        );
      }
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load technical support. Please try again.';
      emit(TechnicalSupportState.error(errorMessage));
    } catch (e) {
      emit(TechnicalSupportState.error(e.toString()));
    }
  }
}
