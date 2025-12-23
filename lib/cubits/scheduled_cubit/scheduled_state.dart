import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/scheduled/data/models/add_schedule_call_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';

part 'scheduled_state.freezed.dart';

@freezed
class ScheduledState with _$ScheduledState {
  const factory ScheduledState.initial() = Initial;
  const factory ScheduledState.loading() = Loading;
  const factory ScheduledState.loaded({
    required List<ScheduledCallModel> scheduledCalls,
    required bool hasReachedMax,
    required int currentPage,
  }) = Loaded;
  const factory ScheduledState.error({required String message}) = Error;
  
  // States for adding scheduled call
  const factory ScheduledState.addScheduleInitial() = AddScheduleInitial;
  const factory ScheduledState.addScheduleLoading() = AddScheduleLoading;
  const factory ScheduledState.addScheduleSuccess({
    required AddScheduleCallResponseModel response,
  }) = AddScheduleSuccess;
  const factory ScheduledState.addScheduleError({
    required String message,
  }) = AddScheduleError;

  // States for scheduled call actions
  const factory ScheduledState.acceptCallLoading() = AcceptCallLoading;
  const factory ScheduledState.acceptCallSuccess() = AcceptCallSuccess;
  const factory ScheduledState.acceptCallError({required String message}) = AcceptCallError;

  const factory ScheduledState.rejectCallLoading() = RejectCallLoading;
  const factory ScheduledState.rejectCallSuccess() = RejectCallSuccess;
  const factory ScheduledState.rejectCallError({required String message}) = RejectCallError;

  const factory ScheduledState.updateDurationLoading() = UpdateDurationLoading;
  const factory ScheduledState.updateDurationSuccess() = UpdateDurationSuccess;
  const factory ScheduledState.updateDurationError({required String message}) = UpdateDurationError;

  const factory ScheduledState.cancelCallLoading() = CancelCallLoading;
  const factory ScheduledState.cancelCallSuccess() = CancelCallSuccess;
  const factory ScheduledState.cancelCallError({required String message}) = CancelCallError;

  const factory ScheduledState.getCallDetailsLoading() = GetCallDetailsLoading;
  const factory ScheduledState.getCallDetailsSuccess({
    required ScheduledCallModel call,
  }) = GetCallDetailsSuccess;
  const factory ScheduledState.getCallDetailsError({required String message}) = GetCallDetailsError;

  const factory ScheduledState.calendarLoading() = CalendarLoading;
  const factory ScheduledState.calendarSuccess({
    required Map<String, dynamic> calendar,
  }) = CalendarSuccess;
  const factory ScheduledState.calendarError({required String message}) = CalendarError;
}
