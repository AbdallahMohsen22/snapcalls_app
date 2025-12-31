import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/subscriptions_cubit/subscriptions_state.dart';
import 'package:snapcalls_app/features/subscriptions/data/repositories/subscriptions_repository.dart';

class SubscriptionsCubit extends Cubit<SubscriptionsState> {
  SubscriptionsCubit() : super(const SubscriptionsState.initial());

  final SubscriptionsRepository _subscriptionsRepository =
      di<SubscriptionsRepository>();

  Future<void> getAllPlans({bool isRefresh = false}) async {
    if (state is Loading) return;

    if (!isRefresh) {
      emit(const SubscriptionsState.loading());
    }

    try {
      final response = await _subscriptionsRepository.getAllPlans();
      emit(SubscriptionsState.loaded(plans: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load plans. Please try again.';
      emit(SubscriptionsState.error(message: errorMessage));
    } catch (e) {
      emit(SubscriptionsState.error(message: e.toString()));
    }
  }

  Future<void> getPlan(int id) async {
    emit(const SubscriptionsState.getPlanLoading());

    try {
      final response = await _subscriptionsRepository.getPlan(id);
      emit(SubscriptionsState.getPlanSuccess(plan: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load plan. Please try again.';
      emit(SubscriptionsState.getPlanError(message: errorMessage));
    } catch (e) {
      emit(SubscriptionsState.getPlanError(message: e.toString()));
    }
  }

  Future<void> subscribe({
    required int planId,
    required String paymentMethod,
  }) async {
    emit(const SubscriptionsState.subscribeLoading());

    try {
      final response = await _subscriptionsRepository.subscribe(
        planId: planId,
        paymentMethod: paymentMethod,
      );
      emit(SubscriptionsState.subscribeSuccess(subscription: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to subscribe. Please try again.';
      emit(SubscriptionsState.subscribeError(message: errorMessage));
    } catch (e) {
      emit(SubscriptionsState.subscribeError(message: e.toString()));
    }
  }

  Future<void> getMyPlan() async {
    emit(const SubscriptionsState.myPlanLoading());

    try {
      final response = await _subscriptionsRepository.getMyPlan();
      emit(SubscriptionsState.myPlanSuccess(subscription: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load your plan. Please try again.';
      emit(SubscriptionsState.myPlanError(message: errorMessage));
    } catch (e) {
      emit(SubscriptionsState.myPlanError(message: e.toString()));
    }
  }
}
