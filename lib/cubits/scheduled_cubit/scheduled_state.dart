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
}
