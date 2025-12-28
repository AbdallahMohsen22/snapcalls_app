import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/scheduled/data/models/add_schedule_call_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';

part 'scheduled_state.freezed.dart';

@freezed
class ScheduledState with _$ScheduledState {
  const factory ScheduledState.initial() = _Initial;
  const factory ScheduledState.loading() = _Loading;
  const factory ScheduledState.loaded({
    required List<ScheduledCallModel> scheduledCalls,
    required bool hasReachedMax,
    required int currentPage,
  }) = _Loaded;
  const factory ScheduledState.error({required String message}) = _Error;

  // States for adding scheduled call
  const factory ScheduledState.addScheduleInitial() = _AddScheduleInitial;
  const factory ScheduledState.addScheduleLoading() = _AddScheduleLoading;
  const factory ScheduledState.addScheduleSuccess({
    required AddScheduleCallResponseModel response,
  }) = _AddScheduleSuccess;
  const factory ScheduledState.addScheduleError({
    required String message,
  }) = _AddScheduleError;

  // States for scheduled call actions
  const factory ScheduledState.acceptCallLoading() = _AcceptCallLoading;
  const factory ScheduledState.acceptCallSuccess() = _AcceptCallSuccess;
  const factory ScheduledState.acceptCallError({required String message}) =
      _AcceptCallError;

  const factory ScheduledState.rejectCallLoading() = _RejectCallLoading;
  const factory ScheduledState.rejectCallSuccess() = _RejectCallSuccess;
  const factory ScheduledState.rejectCallError({required String message}) =
      _RejectCallError;

  const factory ScheduledState.updateDurationLoading() = _UpdateDurationLoading;
  const factory ScheduledState.updateDurationSuccess() = _UpdateDurationSuccess;
  const factory ScheduledState.updateDurationError({required String message}) =
      _UpdateDurationError;

  const factory ScheduledState.cancelCallLoading() = _CancelCallLoading;
  const factory ScheduledState.cancelCallSuccess() = _CancelCallSuccess;
  const factory ScheduledState.cancelCallError({required String message}) =
      _CancelCallError;

  const factory ScheduledState.getCallDetailsLoading() = _GetCallDetailsLoading;
  const factory ScheduledState.getCallDetailsSuccess({
    required ScheduledCallModel call,
  }) = _GetCallDetailsSuccess;
  const factory ScheduledState.getCallDetailsError({required String message}) =
      _GetCallDetailsError;

  const factory ScheduledState.calendarLoading() = _CalendarLoading;
  const factory ScheduledState.calendarSuccess({
    required Map<String, dynamic> calendar,
  }) = _CalendarSuccess;
  const factory ScheduledState.calendarError({required String message}) =
      _CalendarError;
}
