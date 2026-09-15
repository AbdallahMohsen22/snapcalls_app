import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';
import 'package:snapcalls_app/features/calls/data/repositories/call_repository.dart';

class CallsCubit extends Cubit<CallsState> {
  CallsCubit() : super(const CallsState.initial());

  final CallRepository _callRepository = di<CallRepository>();

  Future<void> getCallHistory({bool isRefresh = false}) async {
    final isLoading = state.maybeMap(loading: (_) => true, orElse: () => false);
    if (isLoading) return;

    if (!isRefresh) {
      emit(const CallsState.loading());
    }

    try {
      final response = await _callRepository.getCallHistory();
      emit(CallsState.loaded(calls: response.data));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load call history. Please try again.';
      emit(CallsState.error(message: errorMessage));
    } catch (e) {
      emit(CallsState.error(message: e.toString()));
    }
  }

  Future<void> startCallSession({
    int? scheduledCallId,
    int? receiverId,
    String? receiverName,
    String? receiverAvatar,
    required String type, // 'video' or 'audio'
  }) async {
    emit(const CallsState.startCallLoading());

    try {
      final response = await _callRepository.startCallSession(
        scheduledCallId: scheduledCallId,
        receiverId: receiverId,
        type: type,
      );

      final session = response.session;
      // The backend doesn't always eager-load the receiver relation, which
      // left the call screen showing a generic "User" placeholder. We already
      // know who we're calling client-side, so fill the gap with that.
      final missingReceiver =
          session?.receiver == null || session!.receiver!.name.isEmpty;
      final fallbackReceiver =
          missingReceiver && receiverName != null && receiverName.isNotEmpty
          ? UserModel(
              id: session?.receiverId ?? receiverId ?? 0,
              name: receiverName,
              email: '',
              phone: '',
              isVerified: true,
              avatar: receiverAvatar,
            )
          : session?.receiver;

      // If the backend doesn't return the type in the session object,
      // we use the type we requested to ensure the UI knows what to show.
      final updatedResponse = response.copyWith(
        session: session?.copyWith(
          type: session.type ?? type,
          receiver: fallbackReceiver,
        ),
      );

      emit(CallsState.startCallSuccess(callSession: updatedResponse));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to start call. Please try again.';
      emit(CallsState.startCallError(message: errorMessage));
    } catch (e) {
      emit(CallsState.startCallError(message: e.toString()));
    }
  }

  Future<void> endCallSession(int sessionId) async {
    emit(const CallsState.endCallLoading());

    try {
      final response = await _callRepository.endCallSession(sessionId);
      emit(CallsState.endCallSuccess(callSession: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to end call. Please try again.';
      emit(CallsState.endCallError(message: errorMessage));
    } catch (e) {
      emit(CallsState.endCallError(message: e.toString()));
    }
  }

  Future<void> getCallDetails(int sessionId) async {
    emit(const CallsState.callDetailsLoading());

    try {
      final response = await _callRepository.getCallDetails(sessionId);
      emit(CallsState.callDetailsSuccess(callSession: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['error'] ??
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load call details. Please try again.';
      emit(CallsState.callDetailsError(message: errorMessage));
    } catch (e) {
      emit(CallsState.callDetailsError(message: e.toString()));
    }
  }
}
