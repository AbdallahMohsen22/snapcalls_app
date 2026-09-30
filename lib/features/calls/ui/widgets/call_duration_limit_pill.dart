import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_theme.dart';

/// "Call duration: N minutes" pill shown on the receiver's incoming-call
/// screen when the call has a known fixed duration (e.g. from a scheduled
/// call). Omit this widget entirely for open-ended calls.
class CallDurationLimitPill extends StatelessWidget {
  const CallDurationLimitPill({required this.minutes, super.key});

  final int minutes;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: CallTheme.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: CallTheme.cardBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.callDuration,
                style: TextStyle(color: CallTheme.textMuted, fontSize: 11.sp),
              ),
              SizedBox(height: 2.h),
              Text(
                '$minutes ${context.tr.minutesUnit}',
                style: TextStyle(
                  color: CallTheme.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(width: 14.w),
          Icon(Icons.timer_outlined, color: CallTheme.purple, size: 20.sp),
        ],
      ),
    );
  }
}
