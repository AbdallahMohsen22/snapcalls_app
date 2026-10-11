import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_theme.dart';

/// "Call duration: N minutes" pill on the call screens. A null [minutes]
/// means an open-ended call and shows "Open".
class CallDurationLimitPill extends StatelessWidget {
  const CallDurationLimitPill({required this.minutes, super.key});

  final int? minutes;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
          Icon(
            minutes == null
                ? Icons.all_inclusive_rounded
                : Icons.timer_outlined,
            color: CallTheme.purple,
            size: 20.sp,
          ),
          SizedBox(width: 14.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.callDuration,
                style: TextStyle(color: CallTheme.textMuted, fontSize: 11.sp),
              ),
              SizedBox(height: 2.h),
              Text(
                minutes == null
                    ? context.tr.openEndedCall
                    : '$minutes ${context.tr.minutesUnit}',
                style: TextStyle(
                  color: CallTheme.textPrimary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
