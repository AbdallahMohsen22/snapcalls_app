import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_cubit.dart';
import 'package:snapcalls_app/cubits/scheduled_cubit/scheduled_state.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_avatar_ring.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/snap_calls_brand_header.dart';
import 'package:toastification/toastification.dart';

/// Full-screen "schedule a call" flow: pick the call type, duration, date and
/// time, and a reason that the other person sees before answering.
///
/// Pops with `true` once the call is scheduled, so callers can refresh.
/// Expects a [ScheduledCubit] above it (provided by the route).
class ScheduleCallView extends StatefulWidget {
  const ScheduleCallView({
    required this.receiverId,
    this.receiverName,
    this.receiverAvatarUrl,
    this.initialType = 'audio',
    super.key,
  });

  final int receiverId;

  /// Preselected call type: `'audio'` or `'video'`.
  final String initialType;
  final String? receiverName;

  /// Absolute avatar URL (already resolved), or null/empty for none.
  final String? receiverAvatarUrl;

  /// Opens the screen and resolves to `true` when a call was scheduled.
  static Future<bool> open(
    BuildContext context, {
    required int receiverId,
    String? receiverName,
    String? receiverAvatarUrl,
    String initialType = 'audio',
  }) async {
    final result = await Navigator.of(context).pushNamed(
      scheduleCallPageRoute,
      arguments: {
        'receiverId': receiverId,
        'receiverName': receiverName,
        'receiverAvatarUrl': receiverAvatarUrl,
        'initialType': initialType,
      },
    );
    return result == true;
  }

  @override
  State<ScheduleCallView> createState() => _ScheduleCallViewState();
}

/// How the call length is chosen: one of the minute presets, open-ended (no
/// time limit, like `duration: 'open'` when starting a call), or custom.
enum _DurationMode { preset, open, custom }

class _ScheduleCallViewState extends State<ScheduleCallView> {
  static const _presetMinutes = [3, 5, 10];

  /// Device-local list of recently used reasons, offered in the reason sheet
  /// (the backend has no suggested reasons).
  static const _recentReasonsKey = 'schedule_recent_call_reasons';
  static const _maxRecentReasons = 5;

  late String _type = widget.initialType;
  _DurationMode _durationMode = _DurationMode.preset;
  int _presetDuration = 5;
  int? _customMinutes;
  DateTime? _date;
  TimeOfDay? _time;

  String? _reason;
  List<String> _reasonOptions = const [];

  @override
  void initState() {
    super.initState();
    _loadRecentReasons();
  }

  Future<void> _loadRecentReasons() async {
    final stored = await CacheHelper.getData(_recentReasonsKey);
    if (!mounted || stored is! List) return;
    setState(() => _reasonOptions = stored.whereType<String>().toList());
  }

  /// Persists [reason] at the front of the recent list (deduplicated).
  Future<void> _rememberReason(String reason) {
    final updated = [
      reason,
      ..._reasonOptions.where((r) => r != reason),
    ].take(_maxRecentReasons).toList();
    return CacheHelper.setData(_recentReasonsKey, updated);
  }

  bool get _isOpenDuration => _durationMode == _DurationMode.open;

  /// Chosen length in minutes; null when open-ended or when the custom value
  /// is not a valid positive number (see [_isOpenDuration] to tell apart).
  int? get _durationMinutes {
    switch (_durationMode) {
      case _DurationMode.open:
        return null;
      case _DurationMode.preset:
        return _presetDuration;
      case _DurationMode.custom:
        return _customMinutes;
    }
  }

  void _setDurationMode(_DurationMode mode) {
    setState(() => _durationMode = mode);
  }

  Future<void> _openCustomDurationSheet() async {
    final minutes = await _showGlassSheet<int>(
      context,
      _DurationWheelSheet(initialMinutes: _customMinutes ?? _presetDuration),
    );
    if (minutes == null || !mounted) return;
    setState(() {
      _customMinutes = minutes;
      _durationMode = _DurationMode.custom;
    });
  }

  /// Reason row tap: pick from known reasons if there are any, otherwise go
  /// straight to writing one.
  Future<void> _onReasonTap() async {
    if (_reasonOptions.isEmpty && _reason == null) {
      return _openWriteReasonSheet();
    }
    final options = [
      if (_reason != null) _reason!,
      ..._reasonOptions.where((r) => r != _reason),
    ];
    final result = await _showGlassSheet<_ReasonPickResult>(
      context,
      _ReasonPickerSheet(options: options, selected: _reason),
    );
    if (result == null || !mounted) return;
    if (result.writeNew) return _openWriteReasonSheet();
    setState(() => _reason = result.reason);
  }

  Future<void> _openWriteReasonSheet() async {
    final text = await _showGlassSheet<String>(
      context,
      const _WriteReasonSheet(),
    );
    final reason = text?.trim() ?? '';
    if (reason.isEmpty || !mounted) return;
    setState(() {
      _reason = reason;
      _reasonOptions = [reason, ..._reasonOptions.where((r) => r != reason)];
    });
  }

  DateTime? get _scheduledAt {
    if (_date == null || _time == null) return null;
    return DateTime(
      _date!.year,
      _date!.month,
      _date!.day,
      _time!.hour,
      _time!.minute,
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365 * 5)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      // Default to one minute from now so the suggested time is already in
      // the future. Going through DateTime handles the hour/midnight rollover
      // (e.g. 23:59 -> 00:00).
      initialTime:
          _time ??
          TimeOfDay.fromDateTime(
            DateTime.now().add(const Duration(minutes: 5)),
          ),
    );
    if (picked != null) setState(() => _time = picked);
  }

  void _showError(String message) {
    context.defaultSnackBar(
      title: context.tr.error,
      description: message,
      type: ToastificationType.error,
    );
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    final scheduledAt = _scheduledAt;
    final minutes = _durationMinutes;
    final reason = _reason?.trim() ?? '';

    if (scheduledAt == null || reason.isEmpty) {
      _showError(context.tr.pleaseFillAllFields);
      return;
    }
    if (minutes == null && !_isOpenDuration) {
      _showError(context.tr.enterValidDuration);
      return;
    }
    if (!scheduledAt.isAfter(DateTime.now())) {
      _showError(context.tr.scheduleTimeInPast);
      return;
    }

    context.read<ScheduledCubit>().scheduleCall(
      receiverId: widget.receiverId,
      // Server format, matching the previous dialog: `yyyy-MM-dd HH:mm`.
      callDateTime: DateFormat('yyyy-MM-dd HH:mm', 'en').format(scheduledAt),
      durationMinutes: minutes,
      type: _type,
      reason: reason,
    );
  }

  @override
  Widget build(BuildContext context) {
    final name = (widget.receiverName?.trim().isNotEmpty ?? false)
        ? widget.receiverName!.trim()
        : context.tr.defaultUserName;

    return BlocConsumer<ScheduledCubit, ScheduledState>(
      listener: (context, state) {
        state.maybeWhen(
          addScheduleSuccess: (_) {
            if (_reason != null) unawaited(_rememberReason(_reason!));
            context.defaultSnackBar(
              title: context.tr.ErrorHandler_success,
              description: context.tr.scheduleCall,
              type: ToastificationType.success,
            );
            Navigator.pop(context, true);
          },
          addScheduleError: _showError,
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          addScheduleLoading: () => true,
          orElse: () => false,
        );

        return Scaffold(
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
            title: const SnapCallsBrandHeader(),
          ),
          extendBodyBehindAppBar: true,
          body: GlowBackground(
            child: SafeArea(
              bottom: false,
              child: ListView(
                padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 24.h),
                children: [
                  _ReceiverHeader(
                    name: name,
                    avatarUrl: widget.receiverAvatarUrl ?? '',
                  ),
                  const _SectionDivider(),
                  _SectionTitle(context.tr.scheduleCallType),
                  Row(
                    children: [
                      Expanded(
                        child: _OptionTile(
                          selected: _type == 'audio',
                          onTap: () => setState(() => _type = 'audio'),
                          icon: Icons.call_rounded,
                          label: context.tr.scheduleVoice,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: _OptionTile(
                          selected: _type == 'video',
                          onTap: () => setState(() => _type = 'video'),
                          icon: Icons.videocam_rounded,
                          label: context.tr.video,
                        ),
                      ),
                    ],
                  ),
                  const _SectionDivider(),
                  _SectionTitle(context.tr.callDuration),
                  Row(
                    children: [
                      for (final minutes in _presetMinutes) ...[
                        if (minutes != _presetMinutes.first)
                          SizedBox(width: 10.w),
                        Expanded(
                          child: _OptionTile(
                            selected:
                                _durationMode == _DurationMode.preset &&
                                _presetDuration == minutes,
                            onTap: () => setState(() {
                              _durationMode = _DurationMode.preset;
                              _presetDuration = minutes;
                            }),
                            value: '$minutes',
                            label: context.tr.scheduleMinutes,
                          ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: 20.h),
                  /*_OpenDurationRow(
                    selected: _isOpenDuration,
                    onTap: () => _setDurationMode(_DurationMode.open),
                  ),
                  SizedBox(height: 10.h),*/
                  _CustomDurationRow(
                    selected: _durationMode == _DurationMode.custom,
                    minutes: _customMinutes,
                    onTap: _openCustomDurationSheet,
                  ),
                  const _SectionDivider(),
                  _SectionTitle(context.tr.scheduleDateTime),
                  Row(
                    children: [
                      Expanded(
                        child: _PickerTile(
                          icon: Icons.calendar_month_rounded,
                          label: context.tr.date,
                          value: _date == null
                              ? context.tr.schedulePickDate
                              : DateFormat.yMMMd(
                                  Localizations.localeOf(context).toString(),
                                ).format(_date!),
                          filled: _date != null,
                          onTap: _pickDate,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: _PickerTile(
                          icon: Icons.schedule_rounded,
                          label: context.tr.time,
                          value: _time == null
                              ? context.tr.schedulePickTime
                              : _time!.format(context),
                          filled: _time != null,
                          onTap: _pickTime,
                        ),
                      ),
                    ],
                  ),
                  const _SectionDivider(),
                  _SectionTitle(context.tr.reasonForCall),
                  if (_reason != null) ...[
                    _ReasonOptionCard(
                      text: _reason!,
                      selected: true,
                      onTap: _onReasonTap,
                    ),
                    SizedBox(height: 10.h),
                  ],
                  _WriteReasonRow(
                    label: _reason == null
                        ? context.tr.scheduleReasonHint
                        : context.tr.scheduleWriteAnotherReason,
                    onTap: _reason == null
                        ? _onReasonTap
                        : _openWriteReasonSheet,
                  ),
                  SizedBox(height: 10.h),
                  const _ReasonInfoNote(),
                ],
              ),
            ),
          ),
          bottomNavigationBar: _BottomBar(
            summary: _summaryText(context),
            isVideo: _type == 'video',
            isLoading: isLoading,
            onSubmit: _submit,
          ),
        );
      },
    );
  }

  /// e.g. "Voice • 5 minutes • Oct 12, 2:30 PM".
  String _summaryText(BuildContext context) {
    final parts = <String>[
      _type == 'video' ? context.tr.video : context.tr.scheduleVoice,
      if (_isOpenDuration)
        context.tr.scheduleOpenDuration
      else if (_durationMinutes != null)
        '${_durationMinutes!} ${context.tr.scheduleMinutes}',
      if (_scheduledAt != null)
        DateFormat.MMMd(
          Localizations.localeOf(context).toString(),
        ).add_jm().format(_scheduledAt!),
    ];
    return parts.join('  •  ');
  }
}

// -----------------------------------------------------------------------------
// Pieces
// -----------------------------------------------------------------------------

class _ReceiverHeader extends StatelessWidget {
  const _ReceiverHeader({required this.name, required this.avatarUrl});

  final String name;
  final String avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CallAvatarRing(avatarUrl: avatarUrl, size: 100, active: true),
        Text(
          name,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 4.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_available_rounded,
              size: 15.sp,
              color: AppColors.accentCyan,
            ),
            SizedBox(width: 6.w),
            Text(
              context.tr.scheduleNewCall,
              style: TextStyle(fontSize: 13.sp, color: AppColors.textMuted),
            ),
          ],
        ),
      ],
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Container(
        height: 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.cardBorder.withValues(alpha: 0),
              AppColors.borderStrong,
              AppColors.cardBorder.withValues(alpha: 0),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 17.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Glass tile with the selected state from the design: bright cyan border,
/// glow and a check badge in the corner. Shows either an [icon] or a big
/// [value] above the [label].
class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.selected,
    required this.onTap,
    required this.label,
    this.icon,
    this.value,
  });

  final bool selected;
  final VoidCallback onTap;
  final String label;
  final IconData? icon;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(18.r);
    return Semantics(
      selected: selected,
      button: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: radius,
          border: Border.all(
            color: selected ? AppColors.accentCyan : AppColors.cardBorder,
            width: selected ? 2 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.accentCyan.withValues(alpha: 0.3),
                    blurRadius: 16,
                  ),
                ]
              : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (icon != null)
                          Icon(
                            icon,
                            size: 32.sp,
                            color: selected
                                ? AppColors.accentCyan
                                : const Color(0xFF9B8CFF),
                          )
                        else
                          Text(
                            value ?? '',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              height: 1.1,
                            ),
                          ),
                        SizedBox(height: 6.h),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (selected)
                  PositionedDirectional(
                    top: 8.r,
                    end: 8.r,
                    child: const _CheckBadge(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckBadge extends StatelessWidget {
  const _CheckBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22.r,
      height: 22.r,
      decoration: BoxDecoration(
        color: AppColors.accentCyan,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.accentCyan.withValues(alpha: 0.5),
            blurRadius: 8,
          ),
        ],
      ),
      child: Icon(
        Icons.check_rounded,
        size: 15.sp,
        color: AppColors.background,
      ),
    );
  }
}

/// "Open duration" row: schedules the call with no time limit.
class _OpenDurationRow extends StatelessWidget {
  const _OpenDurationRow({required this.selected, required this.onTap});

  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GlassCard(
        highlighted: selected,
        radius: 16,
        onTap: onTap,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
        child: Row(
          children: [
            Icon(
              Icons.all_inclusive_rounded,
              size: 24.sp,
              color: selected ? AppColors.accentCyan : const Color(0xFF9B8CFF),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr.scheduleOpenDuration,
                    style: TextStyle(
                      color: selected
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    context.tr.scheduleOpenDurationHint,
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
            if (selected) const _CheckBadge(),
          ],
        ),
      ),
    );
  }
}

/// "Custom duration" row; opens the minutes wheel sheet, then shows the
/// chosen value with the selected look.
class _CustomDurationRow extends StatelessWidget {
  const _CustomDurationRow({
    required this.selected,
    required this.minutes,
    required this.onTap,
  });

  final bool selected;
  final int? minutes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasValue = selected && minutes != null;
    return Semantics(
      selected: selected,
      button: true,
      child: GlassCard(
        highlighted: selected,
        radius: 16,
        onTap: onTap,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        child: Row(
          children: [
            if (selected) ...[const _CheckBadge(), SizedBox(width: 10.w)],
            Expanded(
              child: Text(
                hasValue
                    ? '$minutes ${context.tr.scheduleMinutes}'
                    : context.tr.scheduleCustomDurationTitle,
                style: TextStyle(
                  color: hasValue
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                  fontSize: 15.sp,
                  fontWeight: hasValue ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.alarm_rounded,
              size: 24.sp,
              color: selected ? AppColors.accentCyan : const Color(0xFF9B8CFF),
            ),
          ],
        ),
      ),
    );
  }
}

class _PickerTile extends StatelessWidget {
  const _PickerTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.filled,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      highlighted: filled,
      radius: 16,
      onTap: onTap,
      padding: EdgeInsets.all(12.r),
      child: Row(
        children: [
          IconBadge(icon: icon, size: 38),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 11.sp, color: AppColors.textMuted),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: filled
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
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

/// A reason as a selectable card: check badge, text and a document icon
/// (the "selected reason" card in the design).
class _ReasonOptionCard extends StatelessWidget {
  const _ReasonOptionCard({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GlassCard(
        highlighted: selected,
        radius: 16,
        onTap: onTap,
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        child: Row(
          children: [
            if (selected) ...[const _CheckBadge(), SizedBox(width: 10.w)],
            Expanded(
              child: Text(
                text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            SizedBox(width: 10.w),
            IconBadge(
              icon: Icons.description_outlined,
              size: 40,
              color: selected ? AppColors.accentCyan : const Color(0xFF9B8CFF),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Write another reason" row with a pencil icon.
class _WriteReasonRow extends StatelessWidget {
  const _WriteReasonRow({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 16,
      onTap: onTap,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 15.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: AppColors.textMuted, fontSize: 15.sp),
            ),
          ),
          Icon(Icons.edit_rounded, size: 22.sp, color: const Color(0xFF9B8CFF)),
        ],
      ),
    );
  }
}

class _ReasonInfoNote extends StatelessWidget {
  const _ReasonInfoNote();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.info_outline_rounded,
          size: 16.sp,
          color: AppColors.textMuted,
        ),
        SizedBox(width: 6.w),
        Expanded(
          child: Text(
            context.tr.scheduleReasonShownBeforeAnswer,
            style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted),
          ),
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// Bottom sheets
// -----------------------------------------------------------------------------

/// Shows [sheet] as a floating glass bottom sheet (draws its own surface).
Future<T?> _showGlassSheet<T>(BuildContext context, Widget sheet) {
  FocusScope.of(context).unfocus();
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    showDragHandle: false,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.backgroundDeep.withValues(alpha: 0.7),
    builder: (_) => sheet,
  );
}

/// Shell shared by every sheet in this flow: drag handle, centered title with
/// a close button, optional subtitle, body and actions. Lifts above the
/// keyboard.
class _GlassSheet extends StatelessWidget {
  const _GlassSheet({
    required this.title,
    required this.child,
    required this.actions,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    final closeSize = 36.r;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.all(10.r),
        child: Container(
          padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 20.h),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.cardElevated, AppColors.surface],
            ),
            borderRadius: BorderRadius.circular(28.r),
            border: Border.all(color: AppColors.cardBorder),
            boxShadow: [
              BoxShadow(
                color: AppColors.accentPurple.withValues(alpha: 0.12),
                blurRadius: 40,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.borderStrong,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              Row(
                children: [
                  SizedBox(width: closeSize),
                  Expanded(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Tooltip(
                    message: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    child: Material(
                      color: AppColors.background,
                      shape: const CircleBorder(
                        side: BorderSide(color: AppColors.cardBorder),
                      ),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => Navigator.pop(context),
                        child: SizedBox(
                          width: closeSize,
                          height: closeSize,
                          child: Icon(
                            Icons.close_rounded,
                            size: 18.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (subtitle != null) ...[
                SizedBox(height: 8.h),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13.sp),
                ),
              ],
              SizedBox(height: 18.h),
              child,
              SizedBox(height: 20.h),
              actions,
            ],
          ),
        ),
      ),
    );
  }
}

/// Minutes wheel (1–120) with the selected row highlighted and the unit
/// label beside it, as in the "custom duration" design.
class _DurationWheelSheet extends StatefulWidget {
  const _DurationWheelSheet({required this.initialMinutes});

  final int initialMinutes;

  @override
  State<_DurationWheelSheet> createState() => _DurationWheelSheetState();
}

class _DurationWheelSheetState extends State<_DurationWheelSheet> {
  static const _minMinutes = 1;
  static const _maxMinutes = 120;

  late int _selected = widget.initialMinutes.clamp(_minMinutes, _maxMinutes);
  late final _controller = FixedExtentScrollController(
    initialItem: _selected - _minMinutes,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemExtent = 54.h;
    return _GlassSheet(
      title: context.tr.scheduleCustomDurationTitle,
      subtitle: context.tr.scheduleCustomDurationSubtitle,
      actions: GradientButton(
        label: context.tr.scheduleConfirmDuration,
        onPressed: () => Navigator.pop(context, _selected),
      ),
      child: Container(
        height: itemExtent * 3 + 16.h,
        decoration: BoxDecoration(
          color: AppColors.background.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Highlight behind the selected row.
            IgnorePointer(
              child: Container(
                height: itemExtent,
                margin: EdgeInsets.symmetric(horizontal: 8.w),
                decoration: BoxDecoration(
                  gradient: AppColors.cardGradient,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: AppColors.accentCyan.withValues(alpha: 0.45),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accentCyan.withValues(alpha: 0.15),
                      blurRadius: 14,
                    ),
                  ],
                ),
              ),
            ),
            ListWheelScrollView.useDelegate(
              controller: _controller,
              itemExtent: itemExtent,
              physics: const FixedExtentScrollPhysics(),
              diameterRatio: 1.8,
              perspective: 0.003,
              overAndUnderCenterOpacity: 0.5,
              onSelectedItemChanged: (index) {
                HapticFeedback.selectionClick();
                setState(() => _selected = index + _minMinutes);
              },
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: _maxMinutes - _minMinutes + 1,
                builder: (context, index) {
                  final value = index + _minMinutes;
                  final isSelected = value == _selected;
                  return Center(
                    child: Text(
                      '$value',
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.textPrimary
                            : AppColors.textMuted,
                        fontSize: isSelected ? 26.sp : 20.sp,
                        fontWeight: isSelected
                            ? FontWeight.w800
                            : FontWeight.w500,
                      ),
                    ),
                  );
                },
              ),
            ),
            // Unit label inside the highlight, on the leading side.
            PositionedDirectional(
              start: 36.w,
              child: IgnorePointer(
                child: Text(
                  context.tr.scheduleMinutes,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Result of the reason picker: a chosen [reason], or [writeNew] when the
/// user asked to write another one.
typedef _ReasonPickResult = ({String? reason, bool writeNew});

/// "Call reason" sheet: choose one of the known reasons or write another.
class _ReasonPickerSheet extends StatefulWidget {
  const _ReasonPickerSheet({required this.options, this.selected});

  final List<String> options;
  final String? selected;

  @override
  State<_ReasonPickerSheet> createState() => _ReasonPickerSheetState();
}

class _ReasonPickerSheetState extends State<_ReasonPickerSheet> {
  late String? _selected = widget.selected ?? widget.options.firstOrNull;

  @override
  Widget build(BuildContext context) {
    final maxListHeight = MediaQuery.sizeOf(context).height * 0.4;
    return _GlassSheet(
      title: context.tr.reasonForCall,
      actions: GradientButton(
        label: context.tr.scheduleConfirmReason,
        onPressed: _selected == null
            ? null
            : () => Navigator.pop<_ReasonPickResult>(context, (
                reason: _selected,
                writeNew: false,
              )),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxListHeight),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  for (final option in widget.options) ...[
                    _ReasonOptionCard(
                      text: option,
                      selected: option == _selected,
                      onTap: () => setState(() => _selected = option),
                    ),
                    SizedBox(height: 10.h),
                  ],
                ],
              ),
            ),
          ),
          _WriteReasonRow(
            label: context.tr.scheduleWriteAnotherReason,
            onTap: () => Navigator.pop<_ReasonPickResult>(context, (
              reason: null,
              writeNew: true,
            )),
          ),
          SizedBox(height: 12.h),
          const _ReasonInfoNote(),
        ],
      ),
    );
  }
}

/// "Write the call reason" sheet: multiline input + Save / Cancel.
class _WriteReasonSheet extends StatefulWidget {
  const _WriteReasonSheet();

  @override
  State<_WriteReasonSheet> createState() => _WriteReasonSheetState();
}

class _WriteReasonSheetState extends State<_WriteReasonSheet> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Enables/disables Save as the user types.
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() => Navigator.pop(context, _controller.text.trim());

  @override
  Widget build(BuildContext context) {
    final canSave = _controller.text.trim().isNotEmpty;
    final fieldBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: const BorderSide(color: AppColors.accentCyan, width: 1.4),
    );
    return _GlassSheet(
      title: context.tr.scheduleWriteReasonTitle,
      actions: Row(
        children: [
          Expanded(
            child: GradientButton(
              label: context.tr.scheduleSaveReason,
              onPressed: canSave ? _save : null,
              height: 50,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                minimumSize: Size.fromHeight(50.h),
                shape: const StadiumBorder(),
                side: BorderSide(
                  color: AppColors.accentPurple.withValues(alpha: 0.6),
                ),
                backgroundColor: AppColors.background,
              ),
              child: Text(
                context.tr.cancel,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            minLines: 3,
            maxLines: 5,
            maxLength: 200,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) {
              if (canSave) _save();
            },
            style: CustomTextStyle.kTextStyleF15.copyWith(
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              hintText: context.tr.scheduleReasonHint,
              counterText: '',
              filled: true,
              fillColor: AppColors.background.withValues(alpha: 0.6),
              contentPadding: EdgeInsets.all(16.r),
              border: fieldBorder,
              enabledBorder: fieldBorder.copyWith(
                borderSide: BorderSide(
                  color: AppColors.accentCyan.withValues(alpha: 0.5),
                ),
              ),
              focusedBorder: fieldBorder,
            ),
          ),
          SizedBox(height: 10.h),
          const _ReasonInfoNote(),
        ],
      ),
    );
  }
}

/// Pinned footer: summary pill + gradient submit button.
class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.summary,
    required this.isVideo,
    required this.isLoading,
    required this.onSubmit,
  });

  final String summary;
  final bool isVideo;
  final bool isLoading;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final icon = isVideo ? Icons.videocam_rounded : Icons.call_rounded;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.backgroundDeep.withValues(alpha: 0),
            AppColors.backgroundDeep,
          ],
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.only(bottom: 12.h),
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(30.r),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 18.sp, color: const Color(0xFF9B8CFF)),
                    SizedBox(width: 8.w),
                    Flexible(
                      child: Text(
                        summary,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              GradientButton(
                label: context.tr.scheduleCall,
                icon: Icons.event_available_rounded,
                isLoading: isLoading,
                onPressed: isLoading ? null : onSubmit,
                height: 56,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
