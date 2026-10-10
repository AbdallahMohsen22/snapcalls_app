import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';

/// {@template section_header}
/// Section title with a small gradient accent bar and an optional trailing
/// "view all"-style action.
/// {@endtemplate}
class SectionHeader extends StatelessWidget {
  /// {@macro section_header}
  const SectionHeader({
    required this.title,
    super.key,
    this.actionLabel,
    this.onAction,
    this.trailing,
    this.padding,
    this.icon,
  });

  final String title;

  /// Optional leading icon; replaces the gradient accent bar.
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          if (icon != null)
            Icon(icon, color: AppColors.accentCyan, size: 22.sp)
          else
            Container(
              width: 4.w,
              height: 18.h,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.accentCyan, AppColors.accentPurple],
                ),
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          if (trailing != null) trailing!,
          if (actionLabel != null)
            InkWell(
              onTap: onAction,
              borderRadius: BorderRadius.circular(8.r),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      actionLabel!,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accentCyan,
                      ),
                    ),
                    /*SizedBox(width: 2.w),
                    Icon(
                      Directionality.of(context) == TextDirection.rtl
                          ? Icons.chevron_left_rounded
                          : Icons.chevron_right_rounded,
                      size: 18.sp,
                      color: AppColors.accentCyan,
                    ),*/
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// {@template selectable_chip}
/// Pill chip: gradient-filled when [selected], glass otherwise.
/// {@endtemplate}
class SelectableChip extends StatelessWidget {
  /// {@macro selectable_chip}
  const SelectableChip({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(20.r);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        gradient: selected ? AppColors.accentGradient : null,
        color: selected ? null : AppColors.card,
        borderRadius: radius,
        border: Border.all(
          color: selected ? Colors.transparent : AppColors.cardBorder,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: AppColors.accentCyan.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: 16.sp,
                    color: selected
                        ? AppColors.textPrimary
                        : AppColors.textMuted,
                  ),
                  SizedBox(width: 6.w),
                ],
                Text(
                  label,
                  style: TextStyle(
                    color: selected
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                    fontSize: 13.sp,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Small square "+" button (add category / add contact).
class AddSquareButton extends StatelessWidget {
  const AddSquareButton({
    required this.onTap,
    super.key,
    this.tooltip,
    this.size = 38,
  });

  final VoidCallback onTap;
  final String? tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(12.r);
    final button = Material(
      color: AppColors.accentCyan.withValues(alpha: 0.12),
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: AppColors.accentCyan.withValues(alpha: 0.4)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: SizedBox(
          width: size.r,
          height: size.r,
          child: Icon(
            Icons.add_rounded,
            color: AppColors.accentCyan,
            size: 20.sp,
          ),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip, child: button);
  }
}
