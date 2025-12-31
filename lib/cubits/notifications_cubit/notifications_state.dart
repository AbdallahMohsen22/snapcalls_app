import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:snapcalls_app/features/notifications/data/models/notification_model.dart';

part 'notifications_state.freezed.dart';

@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState.initial() = _Initial;
  const factory NotificationsState.loading() = _Loading;
  const factory NotificationsState.loaded({
    required List<NotificationModel> notifications,
    required int unreadCount,
    @Default(false) bool hasReachedMax,
  }) = _Loaded;
  const factory NotificationsState.error({required String message}) = _Error;
  const factory NotificationsState.markReadSuccess() = _MarkReadSuccess;
  const factory NotificationsState.markAllReadSuccess() = _MarkAllReadSuccess;
}
