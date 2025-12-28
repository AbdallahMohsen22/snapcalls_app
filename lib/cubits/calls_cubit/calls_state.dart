import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/calls/data/models/call_history_response_model.dart';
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

  // Call details states
  const factory CallsState.callDetailsLoading() = _CallDetailsLoading;
  const factory CallsState.callDetailsSuccess({
    required CallSessionResponseModel callSession,
  }) = _CallDetailsSuccess;
  const factory CallsState.callDetailsError({required String message}) =
      _CallDetailsError;
}
