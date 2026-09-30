import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';

part 'calls_state.freezed.dart';

@freezed
class CallsState with _$CallsState {
  const factory CallsState.initial() = _Initial;
  const factory CallsState.loading() = _Loading;
  const factory CallsState.loaded({
    required List<CallSessionResponseModel> calls,
  }) = _Loaded;
  const factory CallsState.error({required String message}) = _Error;

  // Start call states
  const factory CallsState.startCallLoading() = _StartCallLoading;
  const factory CallsState.startCallSuccess({
    required CallSessionResponseModel callSession,
  }) = _StartCallSuccess;
  const factory CallsState.startCallError({required String message}) =
      _StartCallError;

  // End call states
  const factory CallsState.endCallLoading() = _EndCallLoading;
  const factory CallsState.endCallSuccess({
    CallSessionResponseModel? callSession,
  }) = _EndCallSuccess;
  const factory CallsState.endCallError({required String message}) =
      _EndCallError;

  // Answer call states (receiver accepting an incoming call)
  const factory CallsState.answerCallLoading() = _AnswerCallLoading;
  const factory CallsState.answerCallSuccess({
    required CallSessionResponseModel callSession,
  }) = _AnswerCallSuccess;
  const factory CallsState.answerCallError({required String message}) =
      _AnswerCallError;

  // An incoming call is ringing (pushed from FCM, not tied to an API call)
  const factory CallsState.incomingCall({
    required CallSessionResponseModel callSession,
  }) = _IncomingCall;

  // The other party ended/declined the call (pushed from FCM) - distinct
  // from endCallSuccess, which is for when *we* end the call via the API.
  const factory CallsState.remoteCallEnded({required int sessionId}) =
      _RemoteCallEnded;

  // Call details states
  const factory CallsState.callDetailsLoading() = _CallDetailsLoading;
  const factory CallsState.callDetailsSuccess({
    required CallSessionResponseModel callSession,
  }) = _CallDetailsSuccess;
  const factory CallsState.callDetailsError({required String message}) =
      _CallDetailsError;
}
