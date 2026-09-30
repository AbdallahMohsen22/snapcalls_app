import 'package:injectable/injectable.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/auth/data/models/update_fcm_token_request_body.dart';
import 'package:snapcalls_app/features/auth/data/models/update_fcm_token_response_model.dart';
import 'package:snapcalls_app/features/auth/data/models/update_voip_token_request_body.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';
import 'package:snapcalls_app/features/auth/login/data/models/login_request_body.dart';
import 'package:snapcalls_app/features/auth/login/data/models/login_response_model.dart';
import 'package:snapcalls_app/features/auth/register/data/models/register_request_body.dart';
import 'package:snapcalls_app/features/auth/register/data/models/register_response_model.dart';
import 'package:dio/dio.dart';
import 'dart:convert';
import 'package:flutter/material.dart';

@lazySingleton
class AuthRepository {
  AuthRepository(this._apiClient) {
    _initUser();
  }

  final ApiClient _apiClient;
  final ValueNotifier<UserModel?> userNotifier = ValueNotifier<UserModel?>(
    null,
  );

  Future<void> _initUser() async {
    userNotifier.value = await getUserData();
  }

  Future<LoginResponseModel> login(LoginRequestBody requestBody) async {
    return _apiClient.login(requestBody);
  }

  Future<RegisterResponseModel> register(
    RegisterRequestBody requestBody,
  ) async {
    final formData = FormData.fromMap({
      'name': requestBody.name,
      'email': requestBody.email,
      'phone': requestBody.phone,
      'password': requestBody.password,
      'password_confirmation': requestBody.passwordConfirmation,
      'fcm_token': requestBody.fcmToken,
    });

    if (requestBody.avatar != null && requestBody.avatar!.isNotEmpty) {
      formData.files.add(
        MapEntry(
          'avatar',
          await MultipartFile.fromFile(requestBody.avatar!),
        ),
      );
    }

    return _apiClient.register(formData);
  }

  Future<void> saveUserData(UserModel user, String token) async {
    // Save token
    await CacheHelper.setSecuredString(
      CacheConstants.userAccessTokenKey,
      token,
    );

    // Save user model as JSON string
    await CacheHelper.setSecuredString(
      CacheConstants.currentUser,
      jsonEncode(user.toJson()),
    );

    // Update notifier
    userNotifier.value = user;
  }

  Future<String?> getToken() async {
    return CacheHelper.getSecuredString(
      CacheConstants.userAccessTokenKey,
    );
  }

  Future<UserModel?> getUserData() async {
    final userJson = await CacheHelper.getSecuredString(
      CacheConstants.currentUser,
    );
    if (userJson != null && userJson.isNotEmpty) {
      return UserModel.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  Future<void> clearUserData() async {
    await CacheHelper.removeSecuredData(CacheConstants.userAccessTokenKey);
    await CacheHelper.removeSecuredData(CacheConstants.currentUser);
    userNotifier.value = null;
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  Future<UpdateFCMTokenResponseModel> updateFcmToken(
    UpdateFCMTokenRequestBody requestBody,
  ) async {
    return await _apiClient.updateFcmToken(requestBody);
  }

  Future<void> updateVoipToken(UpdateVoipTokenRequestBody requestBody) async {
    await _apiClient.updateVoipToken(requestBody);
  }

  Future<void> logout() async {
    await _apiClient.logout();
    await clearUserData();
  }
}
