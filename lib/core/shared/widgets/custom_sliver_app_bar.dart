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
  late final Future<auth.UserModel?> _userFuture;

  @override
  void initState() {
    super.initState();
    _userFuture = di<AuthRepository>().getUserData();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.title != null) {
      return SliverAppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.title!,
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
          ),
        ),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.primaryColor,
          ),
        ),
      );
    }

    return SliverAppBar(
      automaticallyImplyLeading: false,
      expandedHeight: 70.h,
      backgroundColor: Colors.transparent, // Match design background
      elevation: 0,
      title: FutureBuilder<auth.UserModel?>(
        future: _userFuture,
        builder: (context, snapshot) {
          final user = snapshot.data;
          final userName = user?.name ?? 'User';
          final avatarUrl = user?.avatar;

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20.r,
                    backgroundColor: AppColors.primaryColor.withValues(
                      alpha: 0.1,
                    ),
                    //clipBehavior: Clip.antiAlias,
                    child: (avatarUrl != null && avatarUrl.isNotEmpty)
                        ? CachedNetworkImageWrapper(
                            imageUrl: avatarUrl.startsWith('http')
                                ? avatarUrl
                                : "https://snapcall.coddiv.com/$avatarUrl",
                            height: 40.r,
                            width: 40.r,
                            fit: BoxFit.cover,
                          )
                        : Icon(
                            Icons.person,
                            color: AppColors.primaryColor,
                            size: 24.sp,
                          ),
                  ),
                  wGap8,
                  Text(
                    "${context.tr.welcome} $userName",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
              if (widget.showNotification)
                BlocBuilder<NotificationsCubit, NotificationsState>(
                  builder: (context, state) {
                    final count = state.maybeWhen(
                      loaded: (_, unreadCount, __) => unreadCount,
                      orElse: () => 0,
                    );
                    return Stack(
                      children: [
                        IconButton(
                          onPressed: () {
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
                          icon: const Icon(
                            Icons.notifications_none_outlined,
                            color: AppColors.primaryColor,
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                        ),
                        if (count > 0)
                          Positioned(
                            right: 8.w,
                            top: 8.h,
                            child: Container(
                              padding: EdgeInsets.all(4.r),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                count > 99 ? '99+' : '$count',
                                style: TextStyle(
                                  color: Colors.white,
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
