import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/settings/data/models/technical_support_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/terms_and_conditions_response_model.dart';

class SettingsRepository {
  final ApiClient _apiClient;

  SettingsRepository(this._apiClient);

  Future<TechnicalSupportResponseModel> getTechnicalSupport() async {
    return await _apiClient.getTechnicalSupport();
  }

  Future<TermsAndConditionsResponseModel> getTermsAndConditions() {
    return _apiClient.getTermsAndConditions();
  }
}
