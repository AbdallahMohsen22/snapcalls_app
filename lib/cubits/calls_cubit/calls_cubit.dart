import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/services/callkit_service.dart';
import 'package:snapcalls_app/core/services/ringtone_service.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_state.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/calls/data/repositories/call_repository.dart';
import 'package:snapcalls_app/generated/l10n.dart';

class CallsCubit extends Cubit<CallsState> {
  CallsCubit() : super(const CallsState.initial());

  final CallRepository _callRepository = di<CallRepository>();
  final AuthRepository _authRepository = di<AuthRepository>();
  final RingtoneService _ringtoneService = RingtoneService();

  Timer? _incomingCallPollTimer;

  /// Ringing sessions by id, so details only the push carried (time limit,
  /// reason) survive into the answered call.
  final Map<int, CallSessionModel> _incomingDetails = {};
  int? _ringingCallId;
  final Set<int> _dismissedCallIds = {};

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
          // `message` is the user-facing (localized) text; `error` is a
          // technical English fallback.
          e.response?.data?['message'] ??
          e.response?.data?['error'] ??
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
    String duration = 'open',
    String? reason,
  }) async {
    final currentUserId = _authRepository.userNotifier.value?.id;
    if (receiverId != null && receiverId == currentUserId) {
      emit(CallsState.startCallError(message: S.current.cannotCallYourself));
      return;
    }

    emit(const CallsState.startCallLoading());

    try {
      final response = await _callRepository.startCallSession(
        scheduledCallId: scheduledCallId,
        receiverId: receiverId,
        type: type,
        duration: duration,
        reason: reason,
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
          // Keep what the caller chose even if the response omits it, so the
          // in-call countdown and reason work for the caller too.
          durationLimitMinutes:
              session.durationLimitMinutes ?? parseCallDurationLimit(duration),
          reason: session.reason ?? reason,
        ),
      );

      emit(CallsState.startCallSuccess(callSession: updatedResponse));
    } on DioException catch (e) {
      final errorMessage =
          // `message` is the user-facing (localized) text; `error` is a
          // technical English fallback.
          e.response?.data?['message'] ??
          e.response?.data?['error'] ??
          e.message ??
          'Failed to start call. Please try again.';
      emit(CallsState.startCallError(message: errorMessage));
    } catch (e) {
      emit(CallsState.startCallError(message: e.toString()));
    }
  }

  Future<void> endCallSession(int sessionId) async {
    _dismissIncomingCall(sessionId);
    emit(const CallsState.endCallLoading());

    try {
      final response = await _callRepository.endCallSession(sessionId);
      emit(CallsState.endCallSuccess(callSession: response));
    } on DioException catch (e) {
      final errorMessage =
          // `message` is the user-facing (localized) text; `error` is a
          // technical English fallback.
          e.response?.data?['message'] ??
          e.response?.data?['error'] ??
          e.message ??
          'Failed to end call. Please try again.';
      emit(CallsState.endCallError(message: errorMessage));
    } catch (e) {
      emit(CallsState.endCallError(message: e.toString()));
    }
  }

  Future<void> answerCallSession(int sessionId) async {
    _dismissIncomingCall(sessionId);
    emit(const CallsState.answerCallLoading());

    try {
      final response = await _callRepository.answerCallSession(sessionId);
      // The answer response may not repeat the time limit / reason that came
      // with the incoming-call push; carry them over for the in-call screen.
      final ringing = _incomingDetails.remove(sessionId);
      final session = response.session;
      final merged = (ringing == null || session == null)
          ? response
          : response.copyWith(
              session: session.copyWith(
                durationLimitMinutes:
                    session.durationLimitMinutes ??
                    ringing.durationLimitMinutes,
                reason: session.reason ?? ringing.reason,
              ),
            );
      emit(CallsState.answerCallSuccess(callSession: merged));
    } on DioException catch (e) {
      final errorMessage =
          // `message` is the user-facing (localized) text; `error` is a
          // technical English fallback.
          e.response?.data?['message'] ??
          e.response?.data?['error'] ??
          e.message ??
          'Failed to answer call. Please try again.';
      emit(CallsState.answerCallError(message: errorMessage));
    } catch (e) {
      emit(CallsState.answerCallError(message: e.toString()));
    }
  }

  /// Surfaces an incoming call (from FCM or [_pollForIncomingCalls]) so any
  /// listener (e.g. the app-root call listener) can navigate to the ringing
  /// screen, regardless of which screen is currently on top. The ringtone
  /// is started here rather than by the ringing screen's initState, so it's
  /// driven entirely by cubit state and keeps playing across navigation.
  void receiveIncomingCall(CallSessionResponseModel session) {
    _ringingCallId = session.id;
    if (session.session != null)
      _incomingDetails[session.id] = session.session!;
    _ringtoneService.start();
    emit(CallsState.incomingCall(callSession: session));
  }

  /// Details resolved after the push arrived (e.g. the call reason looked
  /// up by the ringing screen), so they carry into the answered call.
  /// Ignored once the call is no longer ringing.
  void updateIncomingDetails(CallSessionModel session) {
    if (_incomingDetails.containsKey(session.id)) {
      _incomingDetails[session.id] = session;
    }
  }

  /// The other party ended/declined the call (FCM push with
  /// `action: 'call_end'`) - lets the ringing or in-call screen react even
  /// though *we* didn't call [endCallSession].
  void handleRemoteCallEnded(int sessionId) {
    _dismissIncomingCall(sessionId);
    emit(CallsState.remoteCallEnded(sessionId: sessionId));
  }

  /// Polls `call/history` for a pending call directed at the current user.
  /// Kept as a redundant safety net alongside the (now-confirmed-working)
  /// FCM push - if a push is ever dropped, this still surfaces the call
  /// within a few seconds.
  void startIncomingCallPolling({
    Duration interval = const Duration(seconds: 5),
  }) {
    _incomingCallPollTimer?.cancel();
    _incomingCallPollTimer = Timer.periodic(
      interval,
      (_) => _pollForIncomingCalls(),
    );
  }

  void stopIncomingCallPolling() {
    _incomingCallPollTimer?.cancel();
    _incomingCallPollTimer = null;
  }

  Future<void> _pollForIncomingCalls() async {
    final currentUserId = _authRepository.userNotifier.value?.id;
    if (currentUserId == null) return;

    try {
      final response = await _callRepository.getCallHistory();
      final pendingForMe = response.data.where((call) {
        return call.status == 'pending' &&
            call.receiverId == currentUserId &&
            call.callerId != currentUserId;
      }).toList()..sort((a, b) => b.id.compareTo(a.id));

      if (pendingForMe.isEmpty) return;

      final incoming = pendingForMe.first;
      if (_dismissedCallIds.contains(incoming.id)) return;
      if (_ringingCallId == incoming.id) return;

      receiveIncomingCall(incoming);
    } catch (e) {
      debugPrint("⚠️ CallsCubit: incoming-call poll failed: $e");
    }
  }

  /// Stops the ringing screen from being re-triggered for a call the user
  /// already answered, rejected, or that ended - called once we know its
  /// outcome, since the backend may take a moment to flip its status away
  /// from 'pending'. Also the single place the ringtone stops and CallKit
  /// (iOS) gets told the call is resolved, so every resolution path
  /// (answer/reject/remote-end) reliably cleans both up.
  void _dismissIncomingCall(int callId) {
    _dismissedCallIds.add(callId);
    CallKitService.endCall(callId);
    if (_ringingCallId == callId) {
      _ringingCallId = null;
      _ringtoneService.stop();
    }
  }

  @override
  Future<void> close() {
    _incomingCallPollTimer?.cancel();
    return super.close();
  }

  Future<void> getCallDetails(int sessionId) async {
    emit(const CallsState.callDetailsLoading());

    try {
      final response = await _callRepository.getCallDetails(sessionId);
      emit(CallsState.callDetailsSuccess(callSession: response));
    } on DioException catch (e) {
      final errorMessage =
          // `message` is the user-facing (localized) text; `error` is a
          // technical English fallback.
          e.response?.data?['message'] ??
          e.response?.data?['error'] ??
          e.message ??
          'Failed to load call details. Please try again.';
      emit(CallsState.callDetailsError(message: errorMessage));
    } catch (e) {
      emit(CallsState.callDetailsError(message: e.toString()));
    }
  }
}
