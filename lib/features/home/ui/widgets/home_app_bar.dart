import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: di<AuthRepository>().userNotifier,
      builder: (context, user, child) {
        final userName = user?.name ?? 'User';
        final avatarUrl = user?.avatar;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_outlined),
              style: IconButton.styleFrom(
                backgroundColor: AppColors.card,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
            Row(
              children: [
                Text(
                  "${context.tr.welcome} $userName",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                SizedBox(width: 8.w),
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.primaryColor.withValues(
                    alpha: 0.1,
                  ),
                  child: ClipOval(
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
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
