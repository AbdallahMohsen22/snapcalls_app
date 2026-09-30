import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_theme.dart';

/// Circular gradient-stroke timer used on the call screens. [progress] is
/// decorative (not tied to a hard countdown, since calls can be open-ended)
/// — it just gives the ring a "filled" look. [glow] renders a brighter,
/// blurred stroke for the receiver's "more active" ringing state.
class CallDurationRing extends StatelessWidget {
  const CallDurationRing({
    required this.label,
    required this.value,
    this.size = 150,
    this.progress = 0.7,
    this.glow = false,
    super.key,
  });

  final String label;
  final String value;
  final double size;
  final double progress;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final dimension = size.r;
    return SizedBox(
      width: dimension,
      height: dimension,
      child: CustomPaint(
        painter: _CallDurationRingPainter(progress: progress, glow: glow),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: CallTheme.textMuted,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                value,
                style: TextStyle(
                  color: CallTheme.textPrimary,
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CallDurationRingPainter extends CustomPainter {
  _CallDurationRingPainter({required this.progress, required this.glow});

  final double progress;
  final bool glow;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 6;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final bgPaint = Paint()
      ..color = CallTheme.cardBorder
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, bgPaint);

    final gradientPaint = Paint()
      ..shader = const SweepGradient(
        colors: [CallTheme.cyan, CallTheme.purple, CallTheme.cyan],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = glow ? 7 : 5
      ..strokeCap = StrokeCap.round;

    if (glow) {
      gradientPaint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    }

    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      gradientPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CallDurationRingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.glow != glow;
}
