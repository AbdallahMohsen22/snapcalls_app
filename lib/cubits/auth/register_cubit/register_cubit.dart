import 'package:snapcalls_app/core/service/voip_token_service.dart';
import 'package:bloc/bloc.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/service/fcm_service.dart';
import 'package:snapcalls_app/core/service/fcm_token_service.dart';
import 'package:snapcalls_app/cubits/auth/register_cubit/register_state.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/auth/register/data/models/register_request_body.dart';
import 'package:dio/dio.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState.initial());

  final AuthRepository _authRepository = di<AuthRepository>();
  final FcmTokenService _fcmTokenService = di<FcmTokenService>();

  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String passwordConfirmation,
    String? avatar,
  }) async {
    emit(const RegisterState.loading());

    try {
      // Get FCM token from secure storage, fallback to fetching it if null
      String? fcmToken = await CacheHelper.getSecuredString(
        CacheConstants.fcmToken,
      );
      if (fcmToken == null || fcmToken.isEmpty) {
        fcmToken = await FcmService.getDeviceToken();
      }

      final requestBody = RegisterRequestBody(
        name: name,
        email: email,
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
        avatar: avatar,
        fcmToken: fcmToken,
      );

      final response = await _authRepository.register(requestBody);

      if (response.status) {
        UserModel? userModel;
        if (response.user != null) {
          userModel = UserModel(
            id: response.user!.id,
            name: response.user!.name,
            email: response.user!.email,
            phone: response.user!.phone,
            avatar: response.user!.avatar,
            isVerified: false,
            otpExpiresAt: response.user!.otpExpiresAt,
            createdAt: response.user!.createdAt,
            updatedAt: response.user!.updatedAt,
          );
        }

        // If token is provided, save user data
        if (response.token != null &&
            response.token!.isNotEmpty &&
            userModel != null) {
          await _authRepository.saveUserData(userModel, response.token!);

          // Update FCM token on server after successful registration
          await _fcmTokenService.updateFcmTokenOnServer();
          await di<VoipTokenService>().updateVoipTokenOnServer();
        }

        emit(
          RegisterState.success(
            user: userModel,
            token: response.token,
            message: response.message,
          ),
        );
      } else {
        // Handle validation errors
        Map<String, List<String>>? errors;
        if (response.errors != null) {
          errors = {};
          if (response.errors!.phone != null) {
            errors['phone'] = response.errors!.phone!;
          }
          if (response.errors!.email != null) {
            errors['email'] = response.errors!.email!;
          }
        }

        emit(
          RegisterState.error(
            message:
                response.message ?? 'Registration failed. Please try again.',
            errors: errors,
          ),
        );
      }
    } on DioException catch (e) {
      Map<String, List<String>>? errors;

      // Try to extract validation errors from response
      if (e.response?.data is Map<String, dynamic>) {
        final data = e.response!.data as Map<String, dynamic>;
        if (data.containsKey('errors')) {
          errors = {};
          final errorData = data['errors'] as Map<String, dynamic>;
          errorData.forEach((key, value) {
            if (value is List) {
              errors![key] = value.cast<String>();
            }
          });
        }
      }

      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Registration failed. Please try again.';

      emit(RegisterState.error(message: errorMessage, errors: errors));
    } catch (e) {
      emit(RegisterState.error(message: e.toString()));
    }
  }
}
