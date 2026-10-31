import 'package:snapcalls_app/generated/l10n.dart';
import 'package:snapcalls_app/core/utils/api_error_message.dart';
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
          AboutUsState.error(response.message ?? S.current.somethingWentWrong),
        );
      }
    } on DioException catch (e) {
      final errorMessage = apiErrorMessage(e);
      emit(AboutUsState.error(errorMessage));
    } catch (e) {
      emit(AboutUsState.error(apiErrorMessage(e)));
    }
  }
}
