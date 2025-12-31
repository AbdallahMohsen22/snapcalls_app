import 'package:snapcalls_app/core/service/api_client.dart';
import 'package:snapcalls_app/features/notifications/data/models/notifications_response_model.dart';
import 'package:snapcalls_app/features/notifications/data/models/unread_count_response_model.dart';

class NotificationsRepository {
  final ApiClient _apiClient;

  NotificationsRepository(this._apiClient);

  Future<NotificationsResponseModel> getAllNotifications({int page = 1}) async {
    return await _apiClient.getAllNotifications(page);
  }

  Future<UnreadCountResponseModel> getUnreadNotificationCount() async {
    return await _apiClient.getUnreadNotificationCount();
  }

  Future<void> markNotificationAsRead(int id) async {
    return await _apiClient.markNotificationAsRead(id);
  }

  Future<void> markAllNotificationsAsRead() async {
    return await _apiClient.markAllNotificationsAsRead();
  }
}
