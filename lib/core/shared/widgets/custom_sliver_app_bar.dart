import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:snapcalls_app/core/router/routes.dart';
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_cubit.dart';
import 'package:snapcalls_app/cubits/notifications_cubit/notifications_state.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart'
    as auth;
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';

class CustomSliverAppBar extends StatefulWidget {
  const CustomSliverAppBar({
    this.currentTab,
    this.title,
    this.showNotification = true,
    super.key,
  });

  final Tabs? currentTab;
  final String? title;
  final bool showNotification;

  @override
  State<CustomSliverAppBar> createState() => _CustomSliverAppBarState();
}

class _CustomSliverAppBarState extends State<CustomSliverAppBar> {
  @override
  Widget build(BuildContext context) {
    if (widget.title != null) {
      return SliverAppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 64.w,
        title: Text(
          widget.title!,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 18.sp,
          ),
        ),
        leading: Navigator.canPop(context)
            ? Center(
                child: GlassIconButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onTap: () => Navigator.pop(context),
                ),
              )
            : null,
      );
    }

    return SliverAppBar(
      automaticallyImplyLeading: false,
      expandedHeight: 76.h,
      toolbarHeight: 76.h,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 16.w,
      title: ValueListenableBuilder<auth.UserModel?>(
        valueListenable: di<AuthRepository>().userNotifier,
        builder: (context, user, child) {
          final userName = user?.name ?? context.tr.guestLabel;
          final avatarUrl = user?.avatar;

          return Row(
            children: [
              Container(
                padding: EdgeInsets.all(2.r),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.accentGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accentCyan.withValues(alpha: 0.35),
                      blurRadius: 14,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Container(
                    width: 42.r,
                    height: 42.r,
                    color: AppColors.card,
                    child: (avatarUrl != null && avatarUrl.isNotEmpty)
                        ? CachedNetworkImageWrapper(
                            imageUrl: avatarUrl.startsWith('http')
                                ? avatarUrl
                                : "https://snapcall.coddiv.com/$avatarUrl",
                            height: 42.r,
                            width: 42.r,
                            fit: BoxFit.cover,
                            useAvatarPlaceholder: true,
                          )
                        : Icon(
                            Icons.person_rounded,
                            color: AppColors.textMuted,
                            size: 24.sp,
                          ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.tr.welcome,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textMuted,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      userName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              if (widget.showNotification)
                BlocBuilder<NotificationsCubit, NotificationsState>(
                  builder: (context, state) {
                    final count = state.maybeWhen(
                      loaded: (_, unreadCount, __) => unreadCount,
                      orElse: () => 0,
                    );
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        GlassIconButton(
                          icon: Icons.notifications_none_rounded,
                          tooltip: context.tr.notifications,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              notificationsPageRoute,
                            ).then((_) {
                              if (context.mounted) {
                                context
                                    .read<NotificationsCubit>()
                                    .getUnreadCount();
                              }
                            });
                          },
                        ),
                        if (count > 0)
                          PositionedDirectional(
                            end: -4.w,
                            top: -4.h,
                            child: Container(
                              constraints: BoxConstraints(minWidth: 18.r),
                              padding: EdgeInsets.symmetric(
                                horizontal: 5.w,
                                vertical: 2.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.reject,
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(
                                  color: AppColors.background,
                                  width: 2,
                                ),
                              ),
                              child: Text(
                                count > 99 ? '99+' : '$count',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Square glass icon button used in app bars (back, notifications, etc).
class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    required this.icon,
    required this.onTap,
    super.key,
    this.tooltip,
    this.color = AppColors.textPrimary,
    this.size = 42,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: SizedBox(
          width: size.r,
          height: size.r,
          child: Icon(icon, color: color, size: 20.sp),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip, child: button);
  }
}
