import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_start_options_dialog.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/schedule_call_dialog.dart';
import 'package:snapcalls_app/generated/assets.dart';

class UserCallListItem extends StatelessWidget {
  const UserCallListItem({required this.user, super.key});

  final AllUsersModel user;

  Future<void> _openScheduleDialog(BuildContext context) async {
    final result = await showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider(
        create: (context) => di<ScheduledCubit>(),
        child: ScheduleCallDialog(receiverId: user.id),
      ),
    );
    if (result == true && context.mounted) {
      await context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  Future<void> _startCall(BuildContext context, String initialType) async {
    final options = await CallStartOptionsDialog.show(
      context,
      receiverName: user.name ?? context.tr.guestLabel,
      initialType: initialType,
    );
    if (options == null || !context.mounted) return;
    await context.read<CallsCubit>().startCallSession(
      receiverId: user.id,
      receiverName: user.name,
      receiverAvatar: user.avatar,
      type: options.type,
      duration: options.duration,
    );
  }

  @override
  Widget build(BuildContext context) {
    final userName = user.name ?? context.tr.guestLabel;
    final avatarUrl = user.avatar ?? "";

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentPurple.withValues(alpha: 0.07),
            blurRadius: 14,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              context.pushNamed(
                userProfilePageRoute,
                arguments: {'user': user},
              );
            },
            child: Container(
              width: 44.r,
              height: 44.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.accentGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryColor.withValues(alpha: 0.3),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(2.r),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.cardElevated,
                  ),
                  child: ClipOval(
                    child: avatarUrl.isNotEmpty
                        ? CachedNetworkImageWrapper(
                            imageUrl: avatarUrl.startsWith('http')
                                ? avatarUrl
                                : "https://snapcall.coddiv.com/$avatarUrl",
                            height: 40.r,
                            width: 40.r,
                            fit: BoxFit.cover,
                            useAvatarPlaceholder: true,
                          )
                        : Container(
                            height: 40.r,
                            width: 40.r,
                            color: AppColors.cardElevated,
                            child: Icon(
                              Icons.person,
                              color: AppColors.accentCyan,
                              size: 22.sp,
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              userName,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14.sp,
                color: AppColors.textPrimary,
                letterSpacing: 0.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _CallMenuButton(
            icon: Icons.videocam_outlined,
            onSchedule: () => _openScheduleDialog(context),
            onInstant: () => _startCall(context, 'video'),
          ),
          SizedBox(width: 8.w),
          _CallMenuButton(
            icon: Icons.call_outlined,
            onSchedule: () => _openScheduleDialog(context),
            onInstant: () => _startCall(context, 'audio'),
          ),
        ],
      ),
    );
  }
}

class _CallMenuButton extends StatelessWidget {
  const _CallMenuButton({
    required this.icon,
    required this.onSchedule,
    required this.onInstant,
  });

  final IconData icon;
  final VoidCallback onSchedule;
  final VoidCallback onInstant;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      offset: const Offset(0, 50),
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      onSelected: (value) {
        if (value == 'schedule') {
          onSchedule();
        } else if (value == 'instant') {
          onInstant();
        }
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        PopupMenuItem<String>(
          value: 'instant',
          child: Row(
            children: [
              Icon(icon, size: 20.sp, color: AppColors.accentCyan),
              SizedBox(width: 8.w),
              Text(
                context.tr.instantCallLabel,
                style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'schedule',
          child: Row(
            children: [
              SvgPicture.asset(
                Assets.svgsInactiveScheduled,
                height: 20.h,
                colorFilter: const ColorFilter.mode(
                  AppColors.accentCyan,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                context.tr.scheduleShort,
                style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
      ],
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardElevated,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.cardBorder),
        ),
        padding: EdgeInsets.all(8.r),
        child: Icon(icon, color: AppColors.textMuted, size: 20.sp),
      ),
    );
  }
}

class UserCallListItemSkeleton extends StatelessWidget {
  const UserCallListItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 22.r, backgroundColor: AppColors.cardElevated),
          SizedBox(width: 12.w),
          Expanded(
            child: Container(
              width: 100.w,
              height: 14.h,
              decoration: BoxDecoration(
                color: AppColors.cardElevated,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.cardBorder),
              borderRadius: BorderRadius.circular(12.r),
              color: AppColors.cardElevated,
            ),
            padding: EdgeInsets.all(8.r),
            child: const Icon(Icons.videocam_outlined, color: AppColors.textMuted),
          ),
          SizedBox(width: 8.w),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.cardBorder),
              borderRadius: BorderRadius.circular(12.r),
              color: AppColors.cardElevated,
            ),
            padding: EdgeInsets.all(8.r),
            child: const Icon(Icons.call_outlined, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
