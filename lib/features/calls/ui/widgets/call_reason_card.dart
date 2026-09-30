import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_theme.dart';

/// Rounded "call reason" card. Collapses to nothing when [reason] is absent
/// — instant (non-scheduled) calls don't carry a reason from the backend.
class CallReasonCard extends StatelessWidget {
  const CallReasonCard({required this.reason, super.key});

  final String? reason;

  @override
  Widget build(BuildContext context) {
    if (reason == null || reason!.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: CallTheme.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: CallTheme.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: CallTheme.cyan.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              Icons.description_outlined,
              color: CallTheme.cyan,
              size: 18.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.reasonForCall,
                  style: TextStyle(color: CallTheme.textMuted, fontSize: 11.sp),
                ),
                SizedBox(height: 2.h),
                Text(
                  reason!,
                  style: TextStyle(
                    color: CallTheme.textPrimary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
