import 'package:snapcalls_app/core/utils/api_error_message.dart';
import 'package:bloc/bloc.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_state.dart';
import 'package:snapcalls_app/features/notifications/data/repositories/notifications_repository.dart';
import 'package:snapcalls_app/features/notifications/data/models/notifications_response_model.dart';
import 'package:snapcalls_app/features/notifications/data/models/unread_count_response_model.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(const NotificationsState.initial());

  final NotificationsRepository _notificationsRepository =
      di<NotificationsRepository>();
  int _page = 1;
  bool _isFetching = false;

  Future<void> getAllNotifications({bool isRefresh = false}) async {
    if (_isFetching && !isRefresh) return;

    // If not refreshing and already has data/reached max, you might want to handle pagination logic here.
    // For simplicity, assuming basic fetch or refresh.

    if (isRefresh) {
      _page = 1;
      emit(const NotificationsState.loading());
    } else {
      final isLoaded = state.maybeMap(
        loaded: (_) => true,
        initial: (_) => true,
        orElse: () => false,
      );
      if (!isLoaded) {
        emit(const NotificationsState.loading());
      }
    }

    _isFetching = true;

    try {
      // Parallel execution for count and list if refreshing/init
      final results = await Future.wait([
        _notificationsRepository.getAllNotifications(page: _page),
        // Only fetch unread count if refresher or initial load, to keep it simple, fetch always
        _notificationsRepository.getUnreadNotificationCount(),
      ]);

      final notificationsResponse = results[0] as NotificationsResponseModel;
      final unreadResponse = results[1] as UnreadCountResponseModel;

      final newNotifications = notificationsResponse.data?.data ?? [];
      final unreadCount = unreadResponse.data?.unreadCount ?? 0;

      emit(
        NotificationsState.loaded(
          notifications: newNotifications,
          unreadCount: unreadCount,
          hasReachedMax: notificationsResponse.data?.nextPageUrl == null,
        ),
      );

      // If we implemented true pagination appending:
      // if (isRefresh) {
      //   emit(NotificationsState.loaded(notifications: newNotifications, unreadCount: unreadCount));
      // } else {
      //   final currentNotifications = (state as _Loaded).notifications;
      //   emit(NotificationsState.loaded(notifications: [...currentNotifications, ...newNotifications], unreadCount: unreadCount));
      // }
      // But given the API structure provided "last_page": 1, it seems small data for now.
      // I will stick to simple set for now as I don't see existing pagination state logic to copy from clearly.
    } catch (e) {
      emit(NotificationsState.error(message: apiErrorMessage(e)));
    } finally {
      _isFetching = false;
    }
  }

  Future<void> getUnreadCount() async {
    try {
      final response = await _notificationsRepository
          .getUnreadNotificationCount();
      final unreadCount = response.data?.unreadCount ?? 0;

      state.maybeMap(
        loaded: (loadedState) {
          emit(loadedState.copyWith(unreadCount: unreadCount));
        },
        orElse: () {
          // No notifications fetched yet (e.g. app just started) - still
          // surface the badge count instead of silently doing nothing.
          emit(
            NotificationsState.loaded(
              notifications: const [],
              unreadCount: unreadCount,
            ),
          );
        },
      );
    } catch (e) {
      // Ignore error for the badge count fetch - don't disrupt the UI.
    }
  }

  Future<void> markAsRead(int id) async {
    try {
      await _notificationsRepository.markNotificationAsRead(id);
      // Optimistically update UI
      // Actually better to just refresh everything or decrement count locally.
      emit(const NotificationsState.markReadSuccess());
      getAllNotifications(isRefresh: true);
    } catch (e) {
      emit(NotificationsState.error(message: apiErrorMessage(e)));
    }
  }

  Future<void> markAllAsRead() async {
    try {
      await _notificationsRepository.markAllNotificationsAsRead();
      emit(const NotificationsState.markAllReadSuccess());
      getAllNotifications(isRefresh: true);
    } catch (e) {
      emit(NotificationsState.error(message: apiErrorMessage(e)));
    }
  }
}
