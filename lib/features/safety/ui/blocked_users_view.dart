import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/blocked_users_cubit/blocked_users_cubit.dart';
import 'package:snapcalls_app/features/safety/ui/safety_actions.dart';

/// Settings → Blocked users: everyone the user has blocked, with Unblock.
class BlockedUsersView extends StatefulWidget {
  const BlockedUsersView({super.key});

  @override
  State<BlockedUsersView> createState() => _BlockedUsersViewState();
}

class _BlockedUsersViewState extends State<BlockedUsersView> {
  @override
  void initState() {
    super.initState();
    context.read<BlockedUsersCubit>().load();
  }

  static String _avatarUrl(String? avatar) {
    if (avatar == null || avatar.isEmpty) return '';
    return avatar.startsWith('http')
        ? avatar
        : "https://snapcall.coddiv.com/$avatar";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leadingWidth: 64.w,
        leading: Center(
          child: GlassIconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onTap: () => Navigator.maybePop(context),
          ),
        ),
        title: Text(context.tr.blockedUsers),
      ),
      body: GlowBackground(
        child: SafeArea(
          child: BlocBuilder<BlockedUsersCubit, BlockedUsersState>(
            builder: (context, state) {
              if (state.isLoading && state.users.isEmpty) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.accentCyan),
                );
              }
              if (state.users.isEmpty) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(24.r),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const IconBadge(
                          icon: Icons.block_rounded,
                          size: 64,
                          circle: true,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          context.tr.noBlockedUsers,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 15.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return RefreshIndicator(
                color: AppColors.accentCyan,
                onRefresh: () => context.read<BlockedUsersCubit>().load(),
                child: ListView.separated(
                  padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
                  itemCount: state.users.length,
                  separatorBuilder: (_, __) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    final user = state.users[index];
                    final avatar = _avatarUrl(user.avatar);
                    final busy = state.busyUserIds.contains(user.id);
                    return GlassCard(
                      radius: 18,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 10.h,
                      ),
                      child: Row(
                        children: [
                          ClipOval(
                            child: avatar.isNotEmpty
                                ? CachedNetworkImageWrapper(
                                    imageUrl: avatar,
                                    width: 44.r,
                                    height: 44.r,
                                    fit: BoxFit.cover,
                                    useAvatarPlaceholder: true,
                                  )
                                : Container(
                                    width: 44.r,
                                    height: 44.r,
                                    color: AppColors.cardElevated,
                                    child: const Icon(
                                      Icons.person_rounded,
                                      color: AppColors.textMuted,
                                    ),
                                  ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Text(
                              user.name ?? context.tr.defaultUserName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          OutlinedButton(
                            onPressed: busy
                                ? null
                                : () => unblockUser(
                                    context,
                                    userId: user.id,
                                    name: user.name,
                                  ),
                            style: OutlinedButton.styleFrom(
                              shape: const StadiumBorder(),
                              side: const BorderSide(
                                color: AppColors.accentCyan,
                              ),
                              foregroundColor: AppColors.accentCyan,
                            ),
                            child: busy
                                ? SizedBox(
                                    width: 16.r,
                                    height: 16.r,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(context.tr.unblockUser),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
