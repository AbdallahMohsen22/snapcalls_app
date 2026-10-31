import 'package:snapcalls_app/generated/l10n.dart';
import 'package:snapcalls_app/core/utils/api_error_message.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/features/settings/data/repos/settings_repository.dart';
import 'update_profile_state.dart';

class UpdateProfileCubit extends Cubit<UpdateProfileState> {
  UpdateProfileCubit() : super(const UpdateProfileState.initial());

  final SettingsRepository _settingsRepository = di<SettingsRepository>();

  Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
    String? password,
    String? currentPassword,
    String? passwordConfirmation,
    String? avatarPath,
  }) async {
    emit(const UpdateProfileState.loading());
    try {
      String? finalAvatarPath = avatarPath;
      if (avatarPath != null) {
        final compressedFile = await Compressor.compressImagePath(avatarPath);
        if (compressedFile != null) {
          finalAvatarPath = compressedFile.path;
        }
      }

      final formData = FormData.fromMap({
        'name': name,
        'email': email,
        'phone': phone,
        if (password != null && password.isNotEmpty) 'password': password,
        if (currentPassword != null && currentPassword.isNotEmpty)
          'current_password': currentPassword,
        if (passwordConfirmation != null && passwordConfirmation.isNotEmpty)
          'password_confirmation': passwordConfirmation,
        if (finalAvatarPath != null)
          'avatar': await MultipartFile.fromFile(
            finalAvatarPath,
            filename: finalAvatarPath.split('/').last,
          ),
      });

      final response = await _settingsRepository.updateProfile(formData);
      if (response.status == 'success') {
        emit(UpdateProfileState.success(response));
      } else {
        emit(
          UpdateProfileState.error(
            response.message ?? S.current.somethingWentWrong,
          ),
        );
      }
    } on DioException catch (e) {
      var errorMessage = apiErrorMessage(e);
      if (e.response?.data != null) {
        final data = e.response!.data;
        if (data is Map) {
          if (data.containsKey('errors')) {
            final errors = data['errors'] as Map;
            errorMessage = errors.values
                .fold(
                  '',
                  (prev, element) =>
                      prev +
                      (element is List
                          ? element.join(', ')
                          : element.toString()) +
                      '\n',
                )
                .trim();
          } else if (data.containsKey('message')) {
            errorMessage = data['message'];
          }
        }
      }
      emit(UpdateProfileState.error(errorMessage));
    } catch (e) {
      emit(UpdateProfileState.error(apiErrorMessage(e)));
    }
  }
}
