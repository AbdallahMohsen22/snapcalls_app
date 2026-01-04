import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/settings/data/models/about_us_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/contact_us_request_body.dart';
import 'package:snapcalls_app/features/settings/data/models/contact_us_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/privacy_policy_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/technical_support_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/terms_and_conditions_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/update_profile_response_model.dart';
import 'package:dio/dio.dart';

class SettingsRepository {
  final ApiClient _apiClient;

  SettingsRepository(this._apiClient);

  Future<TechnicalSupportResponseModel> getTechnicalSupport() async {
    return await _apiClient.getTechnicalSupport();
  }

  Future<TermsAndConditionsResponseModel> getTermsAndConditions() {
    return _apiClient.getTermsAndConditions();
  }

  Future<AboutUsResponseModel> getAboutUs() {
    return _apiClient.aboutUs();
  }

  Future<PrivacyPolicyResponseModel> getPrivacyPolicy() {
    return _apiClient.getPrivacyPolicy();
  }

  Future<ContactUsResponseModel> contactUs(ContactUsRequestBody requestBody) {
    return _apiClient.contactUs(requestBody);
  }

  Future<UpdateProfileResponseModel> updateProfile(FormData formData) {
    return _apiClient.updateProfile(formData);
  }
}
