import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/calls_cubit/calls_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/features/auth/data/models/user_model.dart'
    as auth;
import 'package:snapcalls_app/features/calls/ui/widgets/call_start_options_dialog.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/features/scheduled/ui/views/schedule_call_view.dart';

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
        color: AppColors.accentCyan,
      );
    case 'completed':
      return (label: context.tr.callStatusCompleted, color: AppColors.accept);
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

/// "Today" / "Tomorrow" / "Yesterday" / short date for [time] (local).
String scheduledCallDayLabel(BuildContext context, DateTime time) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(time.year, time.month, time.day);
  switch (day.difference(today).inDays) {
    case 0:
      return context.tr.dateToday;
    case 1:
      return context.tr.dateTomorrow;
    case -1:
      return context.tr.dateYesterday;
    default:
      return DateFormat.MMMd(
        Localizations.localeOf(context).toString(),
      ).format(time);
  }
}

/// A scheduled call: who, why, when, how long, plus quick actions (start now
/// / schedule again) and a Details button.
///
/// Lays out on a single row like the design when there is room (tablets,
/// landscape) and stacks into an identity row + metrics strip on phones.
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

  /// Below this card width the single-row layout gets cramped.
  static const double _wideLayoutMinWidth = 440;

  bool get _isCurrentUserReceiver => call.receiverId == currentUserId;

  auth.UserModel? get _otherUser =>
      _isCurrentUserReceiver ? call.caller : call.receiver;

  int? get _otherUserId =>
      _isCurrentUserReceiver ? call.callerId : call.receiverId;

  static String _resolveAvatarUrl(String? avatar) {
    if (avatar == null || avatar.isEmpty) return "";
    return avatar.startsWith('http')
        ? avatar
        : "https://snapcall.coddiv.com/$avatar";
  }

  Future<void> _scheduleAgain(BuildContext context) async {
    final receiverId = _otherUserId;
    if (receiverId == null) return;
    final scheduled = await ScheduleCallView.open(
      context,
      receiverId: receiverId,
      receiverName: _otherUser?.name,
      receiverAvatarUrl: _resolveAvatarUrl(_otherUser?.avatar),
      initialType: call.type == 'video' ? 'video' : 'audio',
    );
    if (scheduled && context.mounted) {
      await context.read<ScheduledCubit>().getScheduledCalls(isRefresh: true);
    }
  }

  Future<void> _startNow(BuildContext context, String name) async {
    final receiverId = _otherUserId;
    if (receiverId == null) return;
    final options = await CallStartOptionsDialog.show(
      context,
      receiverName: name,
      initialType: call.type == 'audio' ? 'audio' : 'video',
      initialReason: call.reason,
      initialDurationMinutes: call.durationMinutes,
    );
    if (options == null || !context.mounted) return;
    await context.read<CallsCubit>().startCallSession(
      scheduledCallId: call.id,
      receiverId: receiverId,
      receiverName: name,
      receiverAvatar: _otherUser?.avatar,
      type: options.type,
      duration: options.duration,
      reason: options.reason,
    );
  }

  @override
  Widget build(BuildContext context) {
    final name = _otherUser?.name ?? context.tr.defaultUserName;
    final avatarUrl = _resolveAvatarUrl(_otherUser?.avatar);
    final time = call.callDateTime?.toLocal();
    final minutes = call.durationMinutes;
    final isOpenDuration = minutes == null || minutes <= 0;
    final isVideo = call.type == 'video';
    final statusInfo = scheduledCallStatusInfo(context, call.status);

    final avatar = _RingAvatar(url: avatarUrl, size: 52);
    final identity = _Identity(
      name: name,
      reason: call.reason,
      statusInfo: statusInfo,
    );
    final dateCell = _MetricCell(
      icon: Icons.calendar_today_rounded,
      value: time == null ? '—' : scheduledCallDayLabel(context, time),
      caption: time == null ? '' : DateFormat.Hm().format(time),
    );
    final durationCell = _MetricCell(
      icon: Icons.schedule_rounded,
      value: isOpenDuration
          ? context.tr.openEndedCall
          : '$minutes ${context.tr.minutesUnit}',
      caption: context.tr.durationShort,
    );
    final typeButton = _CallTypeButton(
      isVideo: isVideo,
      enabled: _otherUserId != null,
      onStartNow: () => _startNow(context, name),
      onScheduleAgain: () => _scheduleAgain(context),
    );
    final detailsPill = _DetailsPill(onTap: onTap);

    return GlassCard(
      radius: 20,
      onTap: onTap,
      padding: EdgeInsets.all(12.r),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= _wideLayoutMinWidth) {
            return Row(
              children: [
                avatar,
                SizedBox(width: 10.w),
                Expanded(flex: 3, child: identity),
                const _VDivider(),
                Expanded(flex: 2, child: dateCell),
                const _VDivider(),
                Expanded(flex: 2, child: durationCell),
                SizedBox(width: 8.w),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    typeButton,
                    SizedBox(height: 8.h),
                    detailsPill,
                  ],
                ),
                const _Chevron(),
              ],
            );
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  avatar,
                  SizedBox(width: 12.w),
                  Expanded(child: identity),
                  SizedBox(width: 8.w),
                  typeButton,
                ],
              ),
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: AppColors.background.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  children: [
                    Expanded(child: dateCell),
                    const _VDivider(),
                    Expanded(child: durationCell),
                    SizedBox(width: 6.w),
                    detailsPill,
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RingAvatar extends StatelessWidget {
  const _RingAvatar({required this.url, required this.size});

  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final inner = size.r - 5.r;
    return Container(
      width: size.r,
      height: size.r,
      padding: EdgeInsets.all(2.5.r),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.accentGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.accentCyan.withValues(alpha: 0.25),
            blurRadius: 10,
          ),
        ],
      ),
      child: ClipOval(
        child: Container(
          color: AppColors.cardElevated,
          child: url.isNotEmpty
              ? CachedNetworkImageWrapper(
                  imageUrl: url,
                  width: inner,
                  height: inner,
                  fit: BoxFit.cover,
                  useAvatarPlaceholder: true,
                )
              : Icon(
                  Icons.person_rounded,
                  color: AppColors.textMuted,
                  size: inner * 0.55,
                ),
        ),
      ),
    );
  }
}

class _Identity extends StatelessWidget {
  const _Identity({
    required this.name,
    required this.reason,
    required this.statusInfo,
  });

  final String name;
  final String? reason;
  final ({String label, Color color})? statusInfo;

  @override
  Widget build(BuildContext context) {
    final status = statusInfo;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15.sp,
            color: AppColors.textPrimary,
          ),
        ),
        if (reason != null && reason!.trim().isNotEmpty) ...[
          SizedBox(height: 3.h),
          Text(
            reason!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted),
          ),
        ],
        if (status != null) ...[
          SizedBox(height: 6.h),
          _StatusChip(label: status.label, color: status.color),
        ],
      ],
    );
  }
}

/// Icon + bold value on top, muted caption underneath (date / duration).
class _MetricCell extends StatelessWidget {
  const _MetricCell({
    required this.icon,
    required this.value,
    required this.caption,
  });

  final IconData icon;
  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15.sp, color: AppColors.textSecondary),
              SizedBox(width: 5.w),
              Flexible(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          if (caption.isNotEmpty) ...[
            SizedBox(height: 4.h),
            Text(
              caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted),
            ),
          ],
        ],
      ),
    );
  }
}

class _VDivider extends StatelessWidget {
  const _VDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 34.h,
      margin: EdgeInsets.symmetric(horizontal: 2.w),
      color: AppColors.cardBorder,
    );
  }
}

class _Chevron extends StatelessWidget {
  const _Chevron();

  @override
  Widget build(BuildContext context) {
    return Icon(
      Directionality.of(context) == TextDirection.rtl
          ? Icons.chevron_left_rounded
          : Icons.chevron_right_rounded,
      color: AppColors.textMuted,
      size: 22.sp,
    );
  }
}

/// Round gradient badge showing the call type; tap for "start now" /
/// "schedule again".
class _CallTypeButton extends StatelessWidget {
  const _CallTypeButton({
    required this.isVideo,
    required this.enabled,
    required this.onStartNow,
    required this.onScheduleAgain,
  });

  final bool isVideo;
  final bool enabled;
  final VoidCallback onStartNow;
  final VoidCallback onScheduleAgain;

  @override
  Widget build(BuildContext context) {
    final colors = isVideo
        ? const [Color(0xFF5B6CFF), AppColors.accentPurple]
        : const [AppColors.accentCyan, Color(0xFF2D8CFF)];
    final badge = Container(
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
      child: Icon(
        isVideo ? Icons.videocam_rounded : Icons.call_rounded,
        color: AppColors.textPrimary,
        size: 20.sp,
      ),
    );
    if (!enabled) return badge;

    return PopupMenuButton<String>(
      tooltip: isVideo
          ? context.tr.instantVideoCall
          : context.tr.instantAudioCall,
      offset: const Offset(0, 48),
      onSelected: (value) {
        if (value == 'instant') {
          onStartNow();
        } else if (value == 'schedule') {
          onScheduleAgain();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem<String>(
          value: 'instant',
          child: Row(
            children: [
              Icon(
                isVideo ? Icons.videocam_rounded : Icons.call_rounded,
                color: AppColors.accentCyan,
                size: 20.sp,
              ),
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
                Icons.event_repeat_rounded,
                color: AppColors.accentCyan,
                size: 20.sp,
              ),
              SizedBox(width: 10.w),
              Text(context.tr.scheduleAgain),
            ],
          ),
        ),
      ],
      child: badge,
    );
  }
}

class _DetailsPill extends StatelessWidget {
  const _DetailsPill({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(18.r);
    return Material(
      color: AppColors.background.withValues(alpha: 0.6),
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: AppColors.accentCyan.withValues(alpha: 0.7),
          width: 1.2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: RoundedRectangleBorder(borderRadius: radius),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
          child: Text(
            context.tr.scheduleDetails,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.accentCyan,
            ),
          ),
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
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withValues(alpha: 0.4), width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.r,
            height: 6.r,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 5.w),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
