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
      context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  Future<void> _startCall(BuildContext context, String initialType) async {
    final options = await CallStartOptionsDialog.show(
      context,
      receiverName: user.name ?? context.tr.guestLabel,
      initialType: initialType,
    );
    if (options == null || !context.mounted) return;
    context.read<CallsCubit>().startCallSession(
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
        color: AppColors.primaryWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey.shade200),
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
                      color: AppColors.primaryColor.withValues(alpha: 0.1),
                      child: Icon(
                        Icons.person,
                        color: AppColors.primaryColor,
                        size: 22.sp,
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
                color: AppColors.primaryColor,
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
      color: AppColors.primaryWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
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
              Icon(icon, size: 20.sp, color: AppColors.primaryColor),
              SizedBox(width: 8.w),
              Text(context.tr.instantCallLabel, style: TextStyle(fontSize: 14.sp)),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'schedule',
          child: Row(
            children: [
              SvgPicture.asset(Assets.svgsInactiveScheduled, height: 20.h),
              SizedBox(width: 8.w),
              Text(context.tr.scheduleShort, style: TextStyle(fontSize: 14.sp)),
            ],
          ),
        ),
      ],
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.grey.shade300),
        ),
        padding: EdgeInsets.all(8.r),
        child: Icon(icon, color: AppColors.grey.shade500),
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
        color: AppColors.primaryWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 20.r, backgroundColor: AppColors.grey.shade300),
          SizedBox(width: 12.w),
          Expanded(
            child: Container(
              width: 100.w,
              height: 14.h,
              decoration: BoxDecoration(
                color: AppColors.grey.shade300,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.grey.shade300),
              borderRadius: BorderRadius.circular(12.r),
            ),
            padding: EdgeInsets.all(8.r),
            child: Icon(Icons.videocam_outlined, color: AppColors.grey.shade300),
          ),
          SizedBox(width: 8.w),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.grey.shade300),
              borderRadius: BorderRadius.circular(12.r),
            ),
            padding: EdgeInsets.all(8.r),
            child: Icon(Icons.call_outlined, color: AppColors.grey.shade300),
          ),
        ],
      ),
    );
  }
}
