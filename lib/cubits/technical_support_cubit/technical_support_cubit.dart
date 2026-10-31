import 'package:snapcalls_app/generated/l10n.dart';
import 'package:snapcalls_app/core/utils/api_error_message.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/features/settings/data/repos/settings_repository.dart';
import 'package:snapcalls_app/features/settings/data/models/contact_us_request_body.dart';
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
            response.message ?? S.current.somethingWentWrong,
          ),
        );
      }
    } on DioException catch (e) {
      final errorMessage = apiErrorMessage(e);
      emit(TechnicalSupportState.error(errorMessage));
    } catch (e) {
      emit(TechnicalSupportState.error(apiErrorMessage(e)));
    }
  }

  Future<void> contactUs(ContactUsRequestBody requestBody) async {
    emit(const TechnicalSupportState.contactUsLoading());
    try {
      final response = await _settingsRepository.contactUs(requestBody);
      if (response.status == 'success') {
        emit(
          TechnicalSupportState.contactUsSuccess(
            response.message ?? S.current.messageSentSuccessfully,
          ),
        );
      } else {
        emit(
          TechnicalSupportState.contactUsError(
            response.message ?? S.current.somethingWentWrong,
          ),
        );
      }
    } on DioException catch (e) {
      final errorMessage = apiErrorMessage(e);
      emit(TechnicalSupportState.contactUsError(errorMessage));
    } catch (e) {
      emit(TechnicalSupportState.contactUsError(apiErrorMessage(e)));
    }
  }
}
