import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart'
    as auth;
import 'package:snapcalls_app/features/calls/ui/widgets/call_start_options_dialog.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/schedule_call_dialog.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/generated/assets.dart';

({String label, Color color})? scheduledCallStatusInfo(
  BuildContext context,
  String? status,
) {
  switch (status) {
    case 'pending':
      return (
        label: context.tr.callStatusPending,
        color: AppColors.warningColor,
      );
    case 'accepted':
      return (
        label: context.tr.callStatusAccepted,
        color: AppColors.primaryColor,
      );
    case 'completed':
      return (
        label: context.tr.callStatusCompleted,
        color: AppColors.accentGreen,
      );
    case 'cancelled':
    case 'rejected':
      return (
        label: context.tr.callStatusCancelled,
        color: AppColors.errorColor,
      );
    default:
      return null;
  }
}

class ScheduledCallCard extends StatelessWidget {
  const ScheduledCallCard({
    required this.call,
    required this.currentUserId,
    required this.onTap,
    super.key,
  });

  final ScheduledCallModel call;
  final int? currentUserId;
  final VoidCallback onTap;

  bool get _isCurrentUserReceiver => call.receiverId == currentUserId;

  auth.UserModel? get _otherUser =>
      _isCurrentUserReceiver ? call.caller : call.receiver;

  int? get _otherUserId =>
      _isCurrentUserReceiver ? call.callerId : call.receiverId;

  String _resolveAvatarUrl(String? avatar) {
    if (avatar == null || avatar.isEmpty) return "";
    return avatar.startsWith('http')
        ? avatar
        : "https://snapcall.coddiv.com/$avatar";
  }

  Future<void> _openScheduleDialog(BuildContext context) async {
    final receiverId = _otherUserId;
    if (receiverId == null) return;
    final result = await showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider(
        create: (context) => di<ScheduledCubit>(),
        child: ScheduleCallDialog(receiverId: receiverId),
      ),
    );
    if (result == true && context.mounted) {
      await context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = _otherUser?.name ?? context.tr.defaultUserName;
    final avatarUrl = _resolveAvatarUrl(_otherUser?.avatar);
    final day = call.callDateTime?.stringFormat(DateFormatType.dayOnly) ?? "";
    final time =
        call.callDateTime?.stringFormat(DateFormatType.shortDateTime) ?? "";
    final duration = call.durationMinutes?.toString() ?? "0";
    final isVideo = call.type != 'audio';
    final statusInfo = scheduledCallStatusInfo(context, call.status);
    final otherUserId = _otherUserId;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18.r),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: AppColors.accentPurple.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: EdgeInsets.all(14.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 50.r,
                      height: 50.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.accentGradient,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryColor.withValues(alpha: 0.3),
                            blurRadius: 10,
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
                            child: CachedNetworkImageWrapper(
                              imageUrl: avatarUrl,
                              height: 46.r,
                              width: 46.r,
                              fit: BoxFit.cover,
                              useAvatarPlaceholder: true,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -2.r,
                      right: -2.r,
                      child: Container(
                        padding: EdgeInsets.all(3.r),
                        decoration: BoxDecoration(
                          color: isVideo
                              ? AppColors.primaryColor
                              : AppColors.accentGreen,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.card,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          isVideo ? Icons.videocam_rounded : Icons.call_rounded,
                          size: 10.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14.sp,
                                color: AppColors.textPrimary,
                                letterSpacing: 0.2,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (statusInfo != null) ...[
                            SizedBox(width: 6.w),
                            _StatusChip(
                              label: statusInfo.label,
                              color: statusInfo.color,
                            ),
                          ],
                        ],
                      ),
                      if (call.reason != null && call.reason!.isNotEmpty) ...[
                        SizedBox(height: 4.h),
                        Text(
                          call.reason!,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.textMuted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.cardBorder.withValues(alpha: 0),
                    AppColors.cardBorder,
                    AppColors.cardBorder.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.cardElevated,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_today_rounded,
                        size: 11.sp,
                        color: AppColors.accentCyan,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        "$day • $time",
                        style: TextStyle(
                          fontSize: 10.5.sp,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.cardElevated,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.timer_outlined,
                        size: 11.sp,
                        color: AppColors.accentCyan,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        "$duration${context.tr.minutesUnit}",
                        style: TextStyle(
                          fontSize: 10.5.sp,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Tooltip(
                  message: context.tr.scheduleAgain,
                  child: _ActionIconButton(
                    icon: Icons.event_repeat_rounded,
                    onTap: () => _openScheduleDialog(context),
                  ),
                ),
                SizedBox(width: 6.w),
                PopupMenuButton<String>(
                  offset: const Offset(0, 44),
                  color: AppColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: const BorderSide(color: AppColors.cardBorder),
                  ),
                  onSelected: (value) async {
                    if (value == 'schedule') {
                      await _openScheduleDialog(context);
                    } else if (value == 'instant' &&
                        context.mounted &&
                        otherUserId != null) {
                      final options = await CallStartOptionsDialog.show(
                        context,
                        receiverName: name,
                        initialType: call.type == 'audio' ? 'audio' : 'video',
                      );
                      if (options == null || !context.mounted) return;
                      await context.read<CallsCubit>().startCallSession(
                        scheduledCallId: call.id,
                        receiverId: otherUserId,
                        receiverName: name,
                        receiverAvatar: _otherUser?.avatar,
                        type: options.type,
                        duration: options.duration,
                      );
                    }
                  },
                  itemBuilder: (BuildContext context) =>
                      <PopupMenuEntry<String>>[
                        PopupMenuItem<String>(
                          value: 'instant',
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                Assets.svgsInactiveCall,
                                height: 20.h,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.accentCyan,
                                  BlendMode.srcIn,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                context.tr.instantCallLabel,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.textPrimary,
                                ),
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
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardElevated,
                      border: Border.all(color: AppColors.cardBorder),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    padding: EdgeInsets.all(6.r),
                    child: Icon(
                      Icons.more_vert_rounded,
                      size: 18.sp,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withValues(alpha: 0.4), width: 0.8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.sp,
          fontWeight: FontWeight.w600,
          color: color,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _ActionIconButton extends StatelessWidget {
  const _ActionIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardElevated,
          border: Border.all(color: AppColors.cardBorder),
          borderRadius: BorderRadius.circular(10.r),
        ),
        padding: EdgeInsets.all(6.r),
        child: Icon(icon, size: 18.sp, color: AppColors.textMuted),
      ),
    );
  }
}
