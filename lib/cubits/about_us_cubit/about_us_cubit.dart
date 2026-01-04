import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/features/settings/data/repos/settings_repository.dart';
import 'about_us_state.dart';

class AboutUsCubit extends Cubit<AboutUsState> {
  AboutUsCubit() : super(const AboutUsState.initial());

  final SettingsRepository _settingsRepository = di<SettingsRepository>();

  Future<void> getAboutUs() async {
    emit(const AboutUsState.loading());
    try {
      final response = await _settingsRepository.getAboutUs();
      if (response.status == true && response.data != null) {
        emit(AboutUsState.success(response.data!));
      } else {
        emit(
          AboutUsState.error(
            response.message ?? "Failed to fetch about us data",
          ),
        );
      }
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load about us. Please try again.';
      emit(AboutUsState.error(errorMessage));
    } catch (e) {
      emit(AboutUsState.error(e.toString()));
    }
  }
}
