import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_start_options_dialog.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/schedule_call_view.dart';

class UserCallListItem extends StatelessWidget {
  const UserCallListItem({required this.user, super.key});

  final AllUsersModel user;

  Future<void> _openScheduleDialog(
    BuildContext context,
    String initialType,
  ) async {
    final avatar = user.avatar;
    final scheduled = await ScheduleCallView.open(
      context,
      receiverId: user.id,
      receiverName: user.name,
      receiverAvatarUrl: (avatar == null || avatar.isEmpty)
          ? null
          : avatar.startsWith('http')
          ? avatar
          : "https://snapcall.coddiv.com/$avatar",
      initialType: initialType,
    );
    if (scheduled && context.mounted) {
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
      reason: options.reason,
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
            isVideo: true,
            onSchedule: () => _openScheduleDialog(context, 'video'),
            onInstant: () => _startCall(context, 'video'),
          ),
          SizedBox(width: 10.w),
          _CallMenuButton(
            isVideo: false,
            onSchedule: () => _openScheduleDialog(context, 'audio'),
            onInstant: () => _startCall(context, 'audio'),
          ),
        ],
      ),
    );
  }
}

/// Round gradient call badge (purple video / cyan voice, like the
/// scheduled-call card); tap for "instant call" / "schedule".
class _CallMenuButton extends StatelessWidget {
  const _CallMenuButton({
    required this.isVideo,
    required this.onSchedule,
    required this.onInstant,
  });

  final bool isVideo;
  final VoidCallback onSchedule;
  final VoidCallback onInstant;

  static const _videoColors = [Color(0xFF5B6CFF), AppColors.accentPurple];
  static const _voiceColors = [AppColors.accentCyan, Color(0xFF2D8CFF)];

  @override
  Widget build(BuildContext context) {
    final colors = isVideo ? _videoColors : _voiceColors;
    final icon = isVideo ? Icons.videocam_rounded : Icons.call_rounded;

    return PopupMenuButton<String>(
      tooltip: isVideo
          ? context.tr.instantVideoCall
          : context.tr.instantAudioCall,
      offset: const Offset(0, 48),
      onSelected: (value) {
        if (value == 'schedule') {
          onSchedule();
        } else if (value == 'instant') {
          onInstant();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem<String>(
          value: 'instant',
          child: Row(
            children: [
              Icon(icon, color: AppColors.accentCyan, size: 20.sp),
              SizedBox(width: 10.w),
              Text(context.tr.instantCallLabel),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'schedule',
          child: Row(
            children: [
              Icon(
                Icons.calendar_month_rounded,
                color: AppColors.accentCyan,
                size: 20.sp,
              ),
              SizedBox(width: 10.w),
              Text(context.tr.scheduleShort),
            ],
          ),
        ),
      ],
      child: _GradientCircle(colors: colors, icon: icon),
    );
  }
}

/// The badge itself, shared with the loading skeleton.
class _GradientCircle extends StatelessWidget {
  const _GradientCircle({required this.colors, required this.icon});

  final List<Color> colors;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42.r,
      height: 42.r,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.last.withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(icon, color: AppColors.textPrimary, size: 20.sp),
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
          const Opacity(
            opacity: 0.35,
            child: _GradientCircle(
              colors: _CallMenuButton._videoColors,
              icon: Icons.videocam_rounded,
            ),
          ),
          SizedBox(width: 10.w),
          const Opacity(
            opacity: 0.35,
            child: _GradientCircle(
              colors: _CallMenuButton._voiceColors,
              icon: Icons.call_rounded,
            ),
          ),
        ],
      ),
    );
  }
}
