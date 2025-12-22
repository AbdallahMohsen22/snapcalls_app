import 'package:bloc/bloc.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/service/fcm_service.dart';
import 'package:snapcalls_app/core/service/fcm_token_service.dart';
import 'package:snapcalls_app/cubits/auth/login_cubit/login_state.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/auth/login/data/models/login_request_body.dart';
import 'package:dio/dio.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState.initial());

  final AuthRepository _authRepository = di<AuthRepository>();
  final FcmTokenService _fcmTokenService = di<FcmTokenService>();

  Future<void> login(String phone, String password) async {
    emit(const LoginState.loading());

    try {
      // Get FCM token from secure storage, fallback to fetching it if null
      String? fcmToken = await CacheHelper.getSecuredString(
        CacheConstants.fcmToken,
      );
      if (fcmToken == null || fcmToken.isEmpty) {
        fcmToken = await FcmService.getDeviceToken();
      }

      final requestBody = LoginRequestBody(
        phone: phone,
        password: password,
        fcmToken: fcmToken,
      );

      final response = await _authRepository.login(requestBody);

      if (response.status && response.token.isNotEmpty) {
        // Convert LoginUserModel to UserModel
        final userModel = UserModel.fromLoginUserModel(response.user);

        // Save user data and token
        await _authRepository.saveUserData(userModel, response.token);

        // Update FCM token on server after successful login
        await _fcmTokenService.updateFcmTokenOnServer();

        emit(
          LoginState.success(
            user: userModel,
            token: response.token,
          ),
        );
      } else {
        emit(
          LoginState.error(
            message: response.message,
          ),
        );
      }
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Login failed. Please try again.';
      emit(LoginState.error(message: errorMessage));
    } catch (e) {
      emit(
        LoginState.error(
          message: e.toString(),
        ),
      );
    }
  }
}
