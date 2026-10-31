import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_cubit.dart';
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_state.dart';
import 'package:snapcalls_app/features/notifications/data/models/notification_model.dart';
import 'package:intl/intl.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  @override
  void initState() {
    super.initState();
    // Reuse the app-wide NotificationsCubit (the same instance that backs
    // the unread badge in CustomSliverAppBar) so marking items as read here
    // updates the badge immediately, instead of a disconnected instance.
    context.read<NotificationsCubit>().getAllNotifications(isRefresh: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr.notifications),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              context.read<NotificationsCubit>().markAllAsRead();
            },
            child: Text(
              context.tr.markAllAsRead,
              style: TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => EmptyStateView.error(
              fill: true,
              title: context.tr.somethingWentWrong,
              message: message,
              actionLabel: context.tr.tryAgain,
              onAction: () => context
                  .read<NotificationsCubit>()
                  .getAllNotifications(isRefresh: true),
            ),
            loaded: (notifications, unreadCount, hasReachedMax) {
              if (notifications.isEmpty) {
                return RefreshIndicator(
                  color: AppColors.accentCyan,
                  backgroundColor: AppColors.cardElevated,
                  onRefresh: () => context
                      .read<NotificationsCubit>()
                      .getAllNotifications(isRefresh: true),
                  child: EmptyStateView(
                    fill: true,
                    icon: Icons.notifications_active_rounded,
                    title: context.tr.emptyNotificationsTitle,
                    message: context.tr.emptyNotificationsMessage,
                  ),
                );
              }
              return RefreshIndicator(
                onRefresh: () async {
                  await context.read<NotificationsCubit>().getAllNotifications(
                    isRefresh: true,
                  );
                },
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  itemCount: notifications.length,
                  separatorBuilder: (context, index) => SizedBox(height: 12.h),
                  itemBuilder: (context, index) {
                    final notification = notifications[index];
                    return _buildNotificationItem(context, notification);
                  },
                ),
              );
            },
            orElse: () => const Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }

  Widget _buildNotificationItem(
    BuildContext context,
    NotificationModel notification,
  ) {
    final isRead = notification.readAt != null;
    return GestureDetector(
      onTap: () {
        if (!isRead) {
          context.read<NotificationsCubit>().markAsRead(notification.id);
        }
      },
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: isRead
              ? Colors.white
              : AppColors.primaryColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isRead
                ? AppColors.cardBorder
                : AppColors.primaryColor.withOpacity(0.2),
          ),
          boxShadow: [
            if (!isRead)
              BoxShadow(
                color: AppColors.primaryColor.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: isRead
                    ? AppColors.cardElevated
                    : AppColors.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications_outlined,
                color: isRead ? AppColors.textMuted : AppColors.primaryColor,
                size: 24.r,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: isRead
                                ? FontWeight.w600
                                : FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      if (notification.createdAt != null)
                        Text(
                          _formatDate(notification.createdAt!),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.textMuted,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    notification.body,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: isRead
                          ? AppColors.textSecondary
                          : AppColors.textPrimary,
                      height: 1.4,
                    ),
                  ),
                  if (!isRead) ...[
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 8.r,
                          height: 8.r,
                          decoration: const BoxDecoration(
                            color: AppColors.primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return DateFormat('hh:mm a').format(date);
    } else if (difference.inDays < 7) {
      return DateFormat('EEEE').format(date); // Day name
    } else {
      return DateFormat('dd/MM/yyyy').format(date);
    }
  }
}
