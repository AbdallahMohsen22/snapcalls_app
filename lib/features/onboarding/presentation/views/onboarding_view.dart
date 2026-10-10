import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';

part '../manager/onboarding_view_controller.dart';

/// Welcome screen: brand mark, animated clock/waveform hero, headline and the
/// Login / Create account actions.
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends OnboardingViewController {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        body: GlowBackground(
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: _FadeSlideIn(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: Column(
                            children: [
                              SizedBox(height: 28.h),
                              const _SnapCallsLogo(),
                              SizedBox(height: 20.h),
                              SizedBox(
                                width: double.infinity,
                                height: (screenHeight * 0.32).clamp(
                                  200.0,
                                  320.0,
                                ),
                                child: RepaintBoundary(
                                  child: CustomPaint(
                                    painter: _OnboardingHeroPainter(
                                      animation: _heroController,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 24.h),
                              Text(
                                context.tr.onboardingHeadline,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: UiConstants.mainFontFamily,
                                  color: AppColors.textPrimary,
                                  fontSize: 30.sp,
                                  fontWeight: FontWeight.w800,
                                  height: 1.4,
                                ),
                              ),
                              SizedBox(height: 14.h),
                              Text(
                                context.tr.onboardingSubtitle,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: UiConstants.mainFontFamily,
                                  color: AppColors.textMuted,
                                  fontSize: 15.sp,
                                  height: 1.5,
                                ),
                              ),
                              const Spacer(),
                              SizedBox(height: 28.h),
                              _GradientPillButton(
                                label: context.tr.login,
                                onTap: _goToLogin,
                              ),
                              SizedBox(height: 14.h),
                              _OutlinedGradientPillButton(
                                label: context.tr.createNewAccount,
                                onTap: _goToRegister,
                              ),
                              SizedBox(height: 28.h),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Brand mark
// -----------------------------------------------------------------------------

/// Waveform bars (cyan → purple) above the "Snap Calls" wordmark.
class _SnapCallsLogo extends StatelessWidget {
  const _SnapCallsLogo();

  static const _barHeights = [0.42, 0.68, 0.86, 1.0, 0.66, 0.42];

  @override
  Widget build(BuildContext context) {
    final maxBarHeight = 58.h;
    return Column(
      children: [
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF3FE0F7), AppColors.accentPurple],
          ).createShader(bounds),
          child: Directionality(
            // Keep the cyan side on the left in every locale, like the logo.
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final factor in _barHeights)
                  Container(
                    width: 7.w,
                    height: maxBarHeight * factor,
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
              ],
            ),
          ),
        ),
        SizedBox(height: 14.h),
        // Brand name - intentionally not localized.
        Text(
          'Snap Calls',
          textDirection: TextDirection.ltr,
          style: TextStyle(
            fontFamily: UiConstants.mainFontFamily,
            color: AppColors.textPrimary,
            fontSize: 28.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// Hero illustration
// -----------------------------------------------------------------------------

/// Glowing clock ring flanked by audio waveforms, a video-call badge, orbit
/// arcs and twinkling sparkles. Fully vector so it stays sharp on any screen.
class _OnboardingHeroPainter extends CustomPainter {
  _OnboardingHeroPainter({required this.animation}) : super(repaint: animation);

  final Animation<double> animation;

  static const _cyan = Color(0xFF3FE0F7);
  static const _blue = Color(0xFF5B7CFF);
  static const _purple = AppColors.accentPurple;

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final phase = t * 2 * math.pi;
    final center = Offset(size.width / 2 - size.width * 0.04, size.height / 2);
    final ringRadius = size.height * 0.31;
    final badgeSize = ringRadius * 0.62;
    final badgeCenter = Offset(
      center.dx + ringRadius + badgeSize * 0.62,
      center.dy,
    );

    _paintAmbientGlow(canvas, center, ringRadius);
    _paintOrbits(canvas, size, center, phase);
    _paintCenterBeam(canvas, size, center);
    _paintWaveform(
      canvas,
      from: size.width * 0.03,
      to: center.dx - ringRadius - 10,
      centerY: center.dy,
      maxHeight: size.height * 0.22,
      color: _cyan,
      phase: phase,
      risingTowardEnd: true,
    );
    _paintWaveform(
      canvas,
      from: badgeCenter.dx + badgeSize / 2 + 10,
      to: size.width * 0.97,
      centerY: center.dy,
      maxHeight: size.height * 0.16,
      color: _purple,
      phase: phase + 1.3,
      risingTowardEnd: false,
    );
    _paintSparkles(canvas, size, phase);
    _paintClock(canvas, center, ringRadius, phase);
    _paintVideoBadge(canvas, badgeCenter, badgeSize);
  }

  void _paintAmbientGlow(Canvas canvas, Offset center, double radius) {
    final rect = Rect.fromCircle(center: center, radius: radius * 2.4);
    canvas.drawCircle(
      center,
      radius * 2.4,
      Paint()
        ..shader = RadialGradient(
          colors: [
            _blue.withValues(alpha: 0.28),
            _purple.withValues(alpha: 0.10),
            Colors.transparent,
          ],
          stops: const [0, 0.45, 1],
        ).createShader(rect),
    );
  }

  void _paintOrbits(Canvas canvas, Size size, Offset center, double phase) {
    void orbit(double width, double height, double angle, double alpha) {
      final rect = Rect.fromCenter(
        center: Offset.zero,
        width: width,
        height: height,
      );
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..shader = LinearGradient(
          colors: [
            _cyan.withValues(alpha: 0),
            _cyan.withValues(alpha: alpha),
            _purple.withValues(alpha: alpha),
            _purple.withValues(alpha: 0),
          ],
          stops: const [0, 0.3, 0.75, 1],
        ).createShader(rect);
      canvas
        ..save()
        ..translate(center.dx, center.dy)
        ..rotate(angle)
        ..drawOval(rect, paint)
        ..restore();
    }

    final drift = math.sin(phase) * 0.025;
    orbit(size.width * 0.98, size.height * 0.48, -0.16 + drift, 0.55);
    orbit(size.width * 0.80, size.height * 0.70, 0.20 - drift, 0.35);
  }

  /// Faint horizontal light line threading the waveforms and the clock.
  void _paintCenterBeam(Canvas canvas, Size size, Offset center) {
    final rect = Rect.fromLTWH(0, center.dy - 1, size.width, 2);
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          colors: [
            _cyan.withValues(alpha: 0),
            _cyan.withValues(alpha: 0.6),
            _purple.withValues(alpha: 0.6),
            _purple.withValues(alpha: 0),
          ],
        ).createShader(rect)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
    );
  }

  void _paintWaveform(
    Canvas canvas, {
    required double from,
    required double to,
    required double centerY,
    required double maxHeight,
    required Color color,
    required double phase,
    required bool risingTowardEnd,
  }) {
    if (to <= from) return;
    const spacing = 6.0;
    final count = ((to - from) / spacing).floor();
    for (var i = 0; i <= count; i++) {
      final progress = count == 0 ? 1.0 : i / count;
      // Bars grow toward the clock and fade toward the screen edge.
      final envelope = risingTowardEnd ? progress : 1 - progress;
      final wobble = 0.35 + 0.65 * (math.sin(i * 1.7 + phase * 2).abs());
      final barHeight = math.max(3.0, maxHeight * envelope * wobble);
      final x = from + i * spacing;
      final paint = Paint()
        ..color = color.withValues(alpha: 0.25 + 0.75 * envelope)
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        Offset(x, centerY - barHeight / 2),
        Offset(x, centerY + barHeight / 2),
        paint,
      );
    }
  }

  void _paintSparkles(Canvas canvas, Size size, double phase) {
    const points = [
      Offset(0.30, 0.10),
      Offset(0.12, 0.30),
      Offset(0.80, 0.18),
      Offset(0.70, 0.86),
      Offset(0.22, 0.78),
      Offset(0.92, 0.66),
      Offset(0.50, 0.04),
    ];
    for (var i = 0; i < points.length; i++) {
      final p = Offset(points[i].dx * size.width, points[i].dy * size.height);
      final twinkle = 0.35 + 0.65 * ((math.sin(phase * 2 + i * 1.9) + 1) / 2);
      final color = i.isEven ? _cyan : _purple;
      canvas
        ..drawCircle(
          p,
          4,
          Paint()
            ..color = color.withValues(alpha: 0.35 * twinkle)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
        )
        ..drawCircle(
          p,
          1.4,
          Paint()..color = Colors.white.withValues(alpha: twinkle),
        );
    }
  }

  void _paintClock(Canvas canvas, Offset center, double radius, double phase) {
    final ringRect = Rect.fromCircle(center: center, radius: radius);
    const ringGradient = SweepGradient(
      colors: [_cyan, _blue, _purple, Color(0xFFB07CFF), _cyan],
      stops: [0, 0.3, 0.55, 0.75, 1],
      transform: GradientRotation(-math.pi / 2),
    );

    // Dark face.
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFF111A4A), Color(0xFF080D26)],
        ).createShader(ringRect),
    );

    // Outer glow (breathes slowly).
    final breathe = 0.75 + 0.25 * math.sin(phase);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = radius * 0.22
        ..shader = ringGradient.createShader(ringRect)
        ..color = Colors.white.withValues(alpha: 0.55 * breathe)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.16),
    );

    // Main ring + bright inner edge.
    canvas
      ..drawCircle(
        center,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = radius * 0.1
          ..shader = ringGradient.createShader(ringRect),
      )
      ..drawCircle(
        center,
        radius - radius * 0.05,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = Colors.white.withValues(alpha: 0.45),
      );

    // Tick marks (longer and cyan at 12 / 3 / 6 / 9).
    for (var i = 0; i < 12; i++) {
      final angle = i * math.pi / 6 - math.pi / 2;
      final isMajor = i % 3 == 0;
      final outer = radius * 0.80;
      final inner = radius * (isMajor ? 0.64 : 0.70);
      final direction = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(
        center + direction * inner,
        center + direction * outer,
        Paint()
          ..color = isMajor ? _cyan : Colors.white.withValues(alpha: 0.75)
          ..strokeWidth = isMajor ? 3 : 2
          ..strokeCap = StrokeCap.round,
      );
    }

    // Hands: minute at 12, hour at ~4, as in the brand artwork.
    void hand(double angle, double length, double width) {
      final end = center + Offset(math.cos(angle), math.sin(angle)) * length;
      canvas
        ..drawLine(
          center,
          end,
          Paint()
            ..color = _cyan.withValues(alpha: 0.6)
            ..strokeWidth = width * 2.2
            ..strokeCap = StrokeCap.round
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
        )
        ..drawLine(
          center,
          end,
          Paint()
            ..color = const Color(0xFF9EEBFF)
            ..strokeWidth = width
            ..strokeCap = StrokeCap.round,
        );
    }

    hand(-math.pi / 2, radius * 0.58, 4.2);
    hand(math.pi / 6 + 0.1, radius * 0.42, 5);
    canvas.drawCircle(center, 5.5, Paint()..color = const Color(0xFF9EEBFF));
  }

  void _paintVideoBadge(Canvas canvas, Offset center, double size) {
    final rect = Rect.fromCenter(center: center, width: size, height: size);
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(size * 0.28));
    final borderGradient = const LinearGradient(
      colors: [_blue, _purple],
    ).createShader(rect);

    canvas
      ..drawRRect(
        rrect,
        Paint()
          ..shader = borderGradient
          ..color = Colors.white.withValues(alpha: 0.5)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
      )
      ..drawRRect(
        rrect,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1C2366), Color(0xFF12164A)],
          ).createShader(rect),
      )
      ..drawRRect(
        rrect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..shader = borderGradient,
      );

    const icon = Icons.videocam_rounded;
    final painter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          fontSize: size * 0.58,
          color: const Color(0xFFDCD6FF),
        ),
      ),
    )..layout();
    painter.paint(
      canvas,
      center - Offset(painter.width / 2, painter.height / 2),
    );
  }

  @override
  bool shouldRepaint(_OnboardingHeroPainter oldDelegate) =>
      oldDelegate.animation != animation;
}

// -----------------------------------------------------------------------------
// Buttons
// -----------------------------------------------------------------------------

const _buttonGradient = LinearGradient(
  colors: [Color(0xFF3FE0F7), Color(0xFF4F7DFF), Color(0xFF9B5CFF)],
);

/// Responsive pill metrics shared by both onboarding buttons: the height
/// follows the screen but stays within a comfortable tap-target range, and
/// the width is capped so the pills don't stretch edge-to-edge on tablets.
abstract final class _PillMetrics {
  static const double maxWidth = 460;

  static double height(BuildContext context) => 58.h.clamp(50.0, 64.0);

  static BorderRadius radius(BuildContext context) =>
      BorderRadius.circular(height(context) / 2);

  static double fontSize(BuildContext context) => 17.sp.clamp(14.0, 20.0);
}

/// Filled cyan → purple pill with a trailing arrow (primary action).
class _GradientPillButton extends StatelessWidget {
  const _GradientPillButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final height = _PillMetrics.height(context);
    final radius = _PillMetrics.radius(context);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _PillMetrics.maxWidth),
      child: Container(
        width: double.infinity,
        height: height,
        decoration: BoxDecoration(
          gradient: _buttonGradient,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4F7DFF).withValues(alpha: 0.45),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Row(
              children: [
                //SizedBox(width: sideSlot),
                Expanded(
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: UiConstants.mainFontFamily,
                          color: AppColors.textPrimary,
                          fontSize: _PillMetrics.fontSize(context),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                /*SizedBox(
                  width: sideSlot,
                  // `east` never mirrors: it points right in every locale and
                  // sits on the trailing side (the left edge in Arabic, as in
                  // the design).
                  child: Icon(
                    Icons.east_rounded,
                    color: AppColors.textPrimary,
                    size: height * 0.42,
                  ),
                ),*/
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Dark pill with a thin gradient outline (secondary action).
class _OutlinedGradientPillButton extends StatelessWidget {
  const _OutlinedGradientPillButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = _PillMetrics.radius(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _PillMetrics.maxWidth),
      child: Container(
        width: double.infinity,
        height: _PillMetrics.height(context),
        padding: const EdgeInsets.all(1.5),
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: LinearGradient(
            colors: [
              AppColors.accentCyan.withValues(alpha: 0.55),
              AppColors.accentPurple.withValues(alpha: 0.9),
            ],
          ),
        ),
        child: Material(
          color: AppColors.background.withValues(alpha: 0.92),
          borderRadius: radius,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: UiConstants.mainFontFamily,
                      color: AppColors.textPrimary,
                      fontSize: _PillMetrics.fontSize(context) - 1,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One-shot fade + upward slide for the screen content.
class _FadeSlideIn extends StatelessWidget {
  const _FadeSlideIn({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - value)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
