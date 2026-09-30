import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';

/// {@template icon_badge}
/// Rounded-square tinted icon tile (like the document icon on the call
/// reason card). Pass either [icon] or a custom [child] (e.g. an SVG).
/// {@endtemplate}
class IconBadge extends StatelessWidget {
  /// {@macro icon_badge}
  const IconBadge({
    super.key,
    this.icon,
    this.child,
    this.color = AppColors.accentCyan,
    this.size = 40,
    this.iconSize,
    this.circle = false,
  }) : assert(icon != null || child != null, 'Provide an icon or a child');

  final IconData? icon;
  final Widget? child;
  final Color color;
  final double size;
  final double? iconSize;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.r,
      height: size.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : BorderRadius.circular(size.r * 0.3),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: child ??
          Icon(icon, color: color, size: iconSize?.sp ?? size.r * 0.5),
    );
  }
}
