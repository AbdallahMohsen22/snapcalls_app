import 'package:bloc/bloc.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/repositories/scheduled_repository.dart';

class ScheduledCubit extends Cubit<ScheduledState> {
  ScheduledCubit() : super(const ScheduledState.initial());

  final ScheduledRepository _scheduledRepository = di<ScheduledRepository>();

  Future<void> getScheduledCalls({bool isRefresh = false}) async {
    if (state is Loading) return;

    final currentState = state;
    int pageToFetch = 1;
    List<ScheduledCallModel> currentCalls = [];

    if (!isRefresh && currentState is Loaded) {
      if (currentState.hasReachedMax) return;
      pageToFetch = currentState.currentPage + 1;
      currentCalls = currentState.scheduledCalls;
    }

    if (isRefresh || currentState is! Loaded) {
      emit(const ScheduledState.loading());
    }

    try {
      final response = await _scheduledRepository.getAllScheduledCalls(pageToFetch);
      
      final allCalls = isRefresh 
          ? response.data 
          : [...currentCalls, ...response.data];

      emit(ScheduledState.loaded(
        scheduledCalls: allCalls,
        hasReachedMax: response.nextPageUrl == null,
        currentPage: response.currentPage,
      ));
    } catch (e) {
      emit(ScheduledState.error(message: e.toString()));
    }
  }
}
