import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_theme.dart';

/// Small waveform icon + "Snap Calls" wordmark shown at the top of the
/// outgoing/incoming call screens. Not localized — it's the brand name.
class SnapCallsBrandHeader extends StatelessWidget {
  const SnapCallsBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.graphic_eq_rounded, color: CallTheme.cyan, size: 18.sp),
        SizedBox(width: 6.w),
        Text(
          'Snap Calls',
          style: TextStyle(
            color: CallTheme.textPrimary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
