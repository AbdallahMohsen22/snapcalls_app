import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:snapcalls_app/features/scheduled/data/models/add_schedule_call_request_body.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/repositories/scheduled_repository.dart';

class ScheduledCubit extends Cubit<ScheduledState> {
  ScheduledCubit() : super(const ScheduledState.initial());

  final ScheduledRepository _scheduledRepository = di<ScheduledRepository>();
  List<ScheduledCallModel> _allScheduledCalls = [];

  Future<void> getScheduledCalls({bool isRefresh = false}) async {
    final isLoading = state.maybeMap(loading: (_) => true, orElse: () => false);
    if (isLoading) return;

    final alreadyMaxed =
        state.mapOrNull(loaded: (s) => s.hasReachedMax && !isRefresh) ?? false;
    if (alreadyMaxed) return;

    int pageToFetch = 1;
    List<ScheduledCallModel> currentCalls = [];

    state.mapOrNull(
      loaded: (s) {
        pageToFetch = isRefresh ? 1 : s.currentPage + 1;
        currentCalls = s.scheduledCalls;
      },
    );

    if (isRefresh || state.mapOrNull(loaded: (_) => false) == null) {
      emit(const ScheduledState.loading());
    }

    try {
      final response = await _scheduledRepository.getAllScheduledCalls(
        pageToFetch,
      );

      final newData = response.data ?? [];
      final allCalls = isRefresh ? newData : [...currentCalls, ...newData];
      _allScheduledCalls = allCalls;

      emit(
        ScheduledState.loaded(
          scheduledCalls: allCalls,
          hasReachedMax: response.nextPageUrl == null,
          currentPage: response.currentPage ?? 1,
        ),
      );
    } catch (e) {
      emit(ScheduledState.error(message: e.toString()));
    }
  }

  void searchScheduledCalls(String query) {
    state.maybeMap(
      loaded: (s) {
        if (query.isEmpty) {
          emit(s.copyWith(scheduledCalls: _allScheduledCalls));
          return;
        }

        final filtered = _allScheduledCalls.where((call) {
          final receiverName = call.receiver?.name?.toLowerCase() ?? "";
          final reason = call.reason?.toLowerCase() ?? "";
          return receiverName.contains(query.toLowerCase()) ||
              reason.contains(query.toLowerCase());
        }).toList();

        emit(s.copyWith(scheduledCalls: filtered));
      },
      orElse: () {},
    );
  }

  Future<void> scheduleCall({
    required int receiverId,
    required String callDateTime,
    required String type,
    required String reason,

    /// Null schedules an open-ended call with no time limit.
    int? durationMinutes,
  }) async {
    emit(const ScheduledState.addScheduleLoading());

    try {
      final requestBody = AddScheduleCallRequestBody(
        receiverId: receiverId,
        callDateTime: callDateTime,
        durationMinutes: durationMinutes,
        type: type,
        reason: reason,
        duration: durationMinutes == null ? 'open' : durationMinutes.toString(),
      );

      final response = await _scheduledRepository.scheduleCall(requestBody);
      emit(ScheduledState.addScheduleSuccess(response: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to schedule call. Please try again.';
      emit(ScheduledState.addScheduleError(message: errorMessage));
    } catch (e) {
      emit(ScheduledState.addScheduleError(message: e.toString()));
    }
  }

  Future<void> acceptScheduledCall(int id) async {
    emit(const ScheduledState.acceptCallLoading());

    try {
      await _scheduledRepository.acceptScheduledCall(id);
      emit(const ScheduledState.acceptCallSuccess());
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to accept call. Please try again.';
      emit(ScheduledState.acceptCallError(message: errorMessage));
    } catch (e) {
      emit(ScheduledState.acceptCallError(message: e.toString()));
    }
  }

  Future<void> rejectScheduledCall(int id) async {
    emit(const ScheduledState.rejectCallLoading());

    try {
      await _scheduledRepository.rejectScheduledCall(id);
      emit(const ScheduledState.rejectCallSuccess());
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to reject call. Please try again.';
      emit(ScheduledState.rejectCallError(message: errorMessage));
    } catch (e) {
      emit(ScheduledState.rejectCallError(message: e.toString()));
    }
  }

  Future<void> updateScheduledCallDuration({
    required int id,
    required int durationMinutes,
  }) async {
    emit(const ScheduledState.updateDurationLoading());

    try {
      await _scheduledRepository.updateScheduledCallDuration(
        id: id,
        durationMinutes: durationMinutes,
      );
      emit(const ScheduledState.updateDurationSuccess());
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to update duration. Please try again.';
      emit(ScheduledState.updateDurationError(message: errorMessage));
    } catch (e) {
      emit(ScheduledState.updateDurationError(message: e.toString()));
    }
  }

  Future<void> cancelScheduledCall(int id) async {
    emit(const ScheduledState.cancelCallLoading());

    try {
      await _scheduledRepository.cancelScheduledCall(id);
      emit(const ScheduledState.cancelCallSuccess());
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to cancel call. Please try again.';
      emit(ScheduledState.cancelCallError(message: errorMessage));
    } catch (e) {
      emit(ScheduledState.cancelCallError(message: e.toString()));
    }
  }

  Future<void> getScheduledCallDetails(int id) async {
    emit(const ScheduledState.getCallDetailsLoading());

    try {
      final response = await _scheduledRepository.getScheduledCallDetails(id);
      emit(ScheduledState.getCallDetailsSuccess(call: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load call details. Please try again.';
      emit(ScheduledState.getCallDetailsError(message: errorMessage));
    } catch (e) {
      emit(ScheduledState.getCallDetailsError(message: e.toString()));
    }
  }

  Future<void> getScheduledCallsCalendar() async {
    emit(const ScheduledState.calendarLoading());

    try {
      final response = await _scheduledRepository.getScheduledCallsCalendar();
      emit(ScheduledState.calendarSuccess(calendar: response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ??
          e.message ??
          'Failed to load calendar. Please try again.';
      emit(ScheduledState.calendarError(message: errorMessage));
    } catch (e) {
      emit(ScheduledState.calendarError(message: e.toString()));
    }
  }
}
