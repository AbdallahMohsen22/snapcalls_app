import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';

/// {@template gradient_button}
/// Primary call-to-action: a pill filled with the cyan → purple accent
/// gradient and a soft glow. Pass [color] for a solid variant (e.g.
/// [AppColors.reject] for destructive actions).
/// {@endtemplate}
class GradientButton extends StatelessWidget {
  /// {@macro gradient_button}
  const GradientButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.isLoading = false,
    this.color,
    this.height = 54,
    this.expand = true,
    this.textStyle,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final Color? color;
  final double height;
  final bool expand;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;
    final glowColor = color ?? AppColors.primaryColor;
    final radius = BorderRadius.circular(height.h / 2);

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: enabled || isLoading ? 1 : 0.5,
      child: Container(
        width: expand ? double.infinity : null,
        height: height.h,
        decoration: BoxDecoration(
          color: color,
          gradient: color == null ? AppColors.accentGradient : null,
          borderRadius: radius,
          boxShadow: enabled
              ? [
                  BoxShadow(
                    color: glowColor.withValues(alpha: 0.4),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Center(
                child: isLoading
                    ? SizedBox(
                        width: 22.r,
                        height: 22.r,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: AppColors.textPrimary,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null) ...[
                            Icon(
                              icon,
                              color: AppColors.textPrimary,
                              size: 20.sp,
                            ),
                            SizedBox(width: 8.w),
                          ],
                          Flexible(
                            child: Text(
                              label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  textStyle ??
                                  TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
