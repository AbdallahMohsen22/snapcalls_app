import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/calls/data/models/call_history_response_model.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';

part 'calls_state.freezed.dart';

@freezed
class CallsState with _$CallsState {
  const factory CallsState.initial() = Initial;
  const factory CallsState.loading() = Loading;
  const factory CallsState.loaded({
    required List<CallSessionResponseModel> calls,
  }) = Loaded;
  const factory CallsState.error({required String message}) = Error;

  // Start call states
  const factory CallsState.startCallLoading() = StartCallLoading;
  const factory CallsState.startCallSuccess({
    required CallSessionResponseModel callSession,
  }) = StartCallSuccess;
  const factory CallsState.startCallError({required String message}) = StartCallError;

  // End call states
  const factory CallsState.endCallLoading() = EndCallLoading;
  const factory CallsState.endCallSuccess() = EndCallSuccess;
  const factory CallsState.endCallError({required String message}) = EndCallError;
}

