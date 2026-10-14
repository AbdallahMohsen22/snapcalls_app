import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/plan_model.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/subscription_model.dart';

part 'subscriptions_state.freezed.dart';

@freezed
class SubscriptionsState with _$SubscriptionsState {
  const factory SubscriptionsState.initial() = Initial;
  const factory SubscriptionsState.loading() = Loading;
  const factory SubscriptionsState.loaded({required List<PlanModel> plans}) =
      Loaded;
  const factory SubscriptionsState.error({required String message}) = Error;

  // Get single plan states
  const factory SubscriptionsState.getPlanLoading() = GetPlanLoading;
  const factory SubscriptionsState.getPlanSuccess({required PlanModel plan}) =
      GetPlanSuccess;
  const factory SubscriptionsState.getPlanError({required String message}) =
      GetPlanError;

  // Subscribe states
  const factory SubscriptionsState.subscribeLoading() = SubscribeLoading;
  const factory SubscriptionsState.subscribeSuccess({
    required SubscriptionModel subscription,
  }) = SubscribeSuccess;
  const factory SubscriptionsState.subscribeError({required String message}) =
      SubscribeError;

  // My plan states
  const factory SubscriptionsState.myPlanLoading() = MyPlanLoading;
  const factory SubscriptionsState.myPlanSuccess({
    required SubscriptionModel subscription,
  }) = MyPlanSuccess;
  const factory SubscriptionsState.myPlanError({required String message}) =
      MyPlanError;
}
