import 'package:snapcalls_app/core/service/api_client.dart';

import 'package:snapcalls_app/features/subscriptions/data/models/plan_model.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/subscribe_request_body.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/subscription_model.dart';

class SubscriptionsRepository {
  final ApiClient _apiClient;

  SubscriptionsRepository(this._apiClient);

  Future<List<PlanModel>> getAllPlans() async {
    return await _apiClient.getAllPlans();
  }

  Future<PlanModel> getPlan(int id) async {
    return await _apiClient.getPlan(id);
  }

  Future<SubscriptionModel> subscribe({
    required int planId,
    required String paymentMethod,
  }) async {
    final requestBody = SubscribeRequestBody(
      planId: planId,
      paymentMethod: paymentMethod,
    );
    final response = await _apiClient.subscribe(requestBody);
    return response.subscription;
  }

  Future<SubscriptionModel> getMyPlan() async {
    return await _apiClient.getMyPlan();
  }
}
