import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';

/// {@template glass_card}
/// The rounded, hairline-bordered navy card used throughout the app (see the
/// "reason for call" card on the call screens). Optionally tappable, and can
/// be highlighted with an accent border + glow for selected states.
/// {@endtemplate}
class GlassCard extends StatelessWidget {
  /// {@macro glass_card}
  const GlassCard({
    required this.child,
    super.key,
    this.padding,
    this.margin,
    this.radius = 18,
    this.onTap,
    this.onLongPress,
    this.color,
    this.borderColor,
    this.highlighted = false,
    this.width,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double radius;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color? color;
  final Color? borderColor;
  final double? width;

  /// Accent border + soft glow, for selected / active cards.
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius.r);
    return Container(
      width: width,
      margin: margin,
      decoration: BoxDecoration(
        color: color,
        gradient: color == null ? AppColors.cardGradient : null,
        borderRadius: borderRadius,
        border: Border.all(
          color: highlighted
              ? AppColors.accentCyan.withValues(alpha: 0.7)
              : borderColor ?? AppColors.cardBorder,
          width: highlighted ? 1.3 : 1,
        ),
        boxShadow: highlighted
            ? [
                BoxShadow(
                  color: AppColors.accentCyan.withValues(alpha: 0.18),
                  blurRadius: 20,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          borderRadius: borderRadius,
          splashColor: AppColors.accentCyan.withValues(alpha: 0.08),
          highlightColor: AppColors.accentCyan.withValues(alpha: 0.04),
          child: Padding(
            padding: padding ?? EdgeInsets.all(16.r),
            child: child,
          ),
        ),
      ),
    );
  }
}
