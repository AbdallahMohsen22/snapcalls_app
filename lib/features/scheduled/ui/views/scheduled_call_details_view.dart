import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/dependency_injection/injector.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:snapcalls_app/features/auth/data/repositories/auth_repository.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_avatar_ring.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/features/scheduled/ui/widgets/scheduled_call_card.dart';

class ScheduledCallDetailsView extends StatefulWidget {
  const ScheduledCallDetailsView({super.key});

  @override
  State<ScheduledCallDetailsView> createState() =>
      _ScheduledCallDetailsViewState();
}

class _ScheduledCallDetailsViewState extends State<ScheduledCallDetailsView> {
  int? _currentUserId = di<AuthRepository>().userNotifier.value?.id;
  int? _callId;
  bool _didRequestDetails = false;

  @override
  void initState() {
    super.initState();
    _fetchCurrentUser();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Fetch once per screen instead of from build(), which re-ran the
    // request on every rebuild that wasn't a details state.
    if (_didRequestDetails) return;
    _didRequestDetails = true;
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    _callId = args?['callId'] as int?;
    if (_callId != null) {
      context.read<ScheduledCubit>().getScheduledCallDetails(_callId!);
    }
  }

  Future<void> _fetchCurrentUser() async {
    final user = await di<AuthRepository>().getUserData();
    if (mounted) setState(() => _currentUserId = user?.id);
  }

  static String _resolveAvatarUrl(String? avatar) {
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
        title: Text(context.tr.callDetails),
      ),
      body: GlowBackground(
        child: SafeArea(
          child: _callId == null
              ? Center(
                  child: Text(
                    context.tr.callErrorMissingId,
                    style: const TextStyle(color: AppColors.textMuted),
                  ),
                )
              : BlocBuilder<ScheduledCubit, ScheduledState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      getCallDetailsError: (message) => Center(
                        child: Padding(
                          padding: EdgeInsets.all(24.r),
                          child: Text(
                            message,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: AppColors.errorColor),
                          ),
                        ),
                      ),
                      getCallDetailsSuccess: (call) =>
                          _buildDetailsBody(context, call),
                      orElse: () => const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.accentCyan,
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }

  Widget _buildDetailsBody(BuildContext context, ScheduledCallModel call) {
    final locale = Localizations.localeOf(context).toString();
    final time = call.callDateTime?.toLocal();
    final minutes = call.durationMinutes;
    final isVideo = call.type == 'video';
    final isReceiver =
        _currentUserId != null && call.receiverId == _currentUserId;
    // Show the *other* person - previously this always showed the receiver,
    // i.e. yourself on calls that were scheduled with you.
    final other = isReceiver ? call.caller : call.receiver;
    final status = _statusStyle(context, call.status);
    final canRespond = call.status == 'pending' && isReceiver;

    return ListView(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 28.h),
      children: [
        Center(
          child: CallAvatarRing(
            avatarUrl: _resolveAvatarUrl(other?.avatar),
            size: 110,
            active: call.status == 'pending' || call.status == 'accepted',
          ),
        ),
        Text(
          other?.name ?? context.tr.unknownName,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        if (other?.phone.isNotEmpty ?? false) ...[
          SizedBox(height: 4.h),
          Text(
            other!.phone,
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: TextStyle(fontSize: 14.sp, color: AppColors.textMuted),
          ),
        ],
        SizedBox(height: 12.h),
        Center(
          child: _StatusPill(label: status.label, color: status.color),
        ),
        SizedBox(height: 24.h),

        GlassCard(
          radius: 22,
          padding: EdgeInsets.all(14.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionHeader(
                title: context.tr.callInformation,
                icon: Icons.event_note_rounded,
              ),
              _InfoGrid(
                tiles: [
                  _InfoTile(
                    icon: Icons.calendar_today_rounded,
                    label: context.tr.date,
                    value: time == null
                        ? context.tr.unknownValue
                        : '${scheduledCallDayLabel(context, time)} · '
                              '${DateFormat.MMMd(locale).format(time)}',
                  ),
                  _InfoTile(
                    icon: Icons.schedule_rounded,
                    label: context.tr.time,
                    value: time == null
                        ? context.tr.unknownValue
                        : DateFormat.jm(locale).format(time),
                  ),
                  _InfoTile(
                    icon: Icons.timer_outlined,
                    label: context.tr.callDuration,
                    value: (minutes ?? 0) > 0
                        ? '$minutes ${context.tr.minutesUnit}'
                        : context.tr.openEndedCall,
                  ),
                  _InfoTile(
                    icon: isVideo ? Icons.videocam_rounded : Icons.call_rounded,
                    iconColor: isVideo
                        ? const Color(0xFF9B8CFF)
                        : AppColors.accentCyan,
                    label: context.tr.callTypeLabel,
                    value: isVideo ? context.tr.video : context.tr.audioType,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),

        GlassCard(
          radius: 22,
          padding: EdgeInsets.all(14.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionHeader(
                title: context.tr.reasonForCall,
                icon: Icons.description_outlined,
              ),
              Text(
                (call.reason?.trim().isNotEmpty ?? false)
                    ? call.reason!
                    : context.tr.callReasonNotSpecified,
                style: TextStyle(
                  fontSize: 15.sp,
                  height: 1.5,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),

        if (canRespond) ...[
          SizedBox(height: 28.h),
          Row(
            children: [
              Expanded(
                child: GradientButton(
                  label: context.tr.accept,
                  icon: Icons.check_rounded,
                  color: AppColors.accept,
                  height: 52,
                  onPressed: () {
                    context.read<ScheduledCubit>().acceptScheduledCall(call.id);
                    Navigator.pop(context);
                  },
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    context.read<ScheduledCubit>().rejectScheduledCall(call.id);
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close_rounded),
                  label: Text(context.tr.reject),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.errorColor,
                    backgroundColor: AppColors.errorColor.withValues(
                      alpha: 0.08,
                    ),
                    side: const BorderSide(
                      color: AppColors.errorColor,
                      width: 1.4,
                    ),
                    minimumSize: Size.fromHeight(52.h),
                    shape: const StadiumBorder(),
                    textStyle: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  ({String label, Color color}) _statusStyle(
    BuildContext context,
    String? status,
  ) {
    if (status == 'ended') {
      return (label: context.tr.callStatusEnded, color: AppColors.errorColor);
    }
    return scheduledCallStatusInfo(context, status ?? 'pending') ??
        (label: context.tr.callStatusPending, color: AppColors.warningColor);
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color.withValues(alpha: 0.6)),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.18), blurRadius: 12),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8.r,
            height: 8.r,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 8.w),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Two-column grid of [_InfoTile]s that drops to one column when narrow.
class _InfoGrid extends StatelessWidget {
  const _InfoGrid({required this.tiles});

  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth < 260 ? 1 : 2;
        final gap = 10.r;
        final tileWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final tile in tiles) SizedBox(width: tileWidth, child: tile),
          ],
        );
      },
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor = AppColors.accentCyan,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          IconBadge(icon: icon, size: 36, color: iconColor),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11.sp, color: AppColors.textMuted),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
