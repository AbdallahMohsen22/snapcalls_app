import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/shared/widgets/gradient_button.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';

/// Friendly "nothing here yet" view used across the app.
///
/// Shows a glowing gradient icon, a short [title], a [message] that tells the
/// user what to do next, and optional [actionLabel] / [secondaryLabel]
/// buttons. Use [compact] inside cards and sections, and [fill] when it is
/// the whole body of a scrollable screen (keeps pull-to-refresh working and
/// never overflows on small screens or with the keyboard open).
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
    this.secondaryLabel,
    this.onSecondary,
    this.compact = false,
    this.fill = false,
    this.isError = false,
    super.key,
  });

  /// Error variant: same layout, red tint, and a "try again" style action.
  const EmptyStateView.error({
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    this.compact = false,
    this.fill = false,
    super.key,
  }) : icon = Icons.wifi_tethering_error_rounded,
       actionIcon = Icons.refresh_rounded,
       secondaryLabel = null,
       onSecondary = null,
       isError = true;

  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;
  final bool compact;
  final bool fill;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final content = _buildContent();
    if (!fill) return content;

    // Full-screen body: center vertically, but scroll when space runs out.
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.hasBoundedHeight ? constraints.maxHeight : 0,
          ),
          child: Center(child: content),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final orbSize = compact ? 64.0 : 104.0;
    final accent = isError ? AppColors.errorColor : AppColors.accentCyan;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 12 * (1 - t)),
          child: child,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 12.w : 32.w,
          vertical: compact ? 18.h : 28.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _GlowOrb(
              icon: icon,
              size: orbSize,
              accent: accent,
              isError: isError,
            ),
            SizedBox(height: compact ? 12.h : 22.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: compact ? 15.sp : 18.sp,
                fontWeight: FontWeight.w700,
                height: 1.3,
              ),
            ),
            if (message != null && message!.isNotEmpty) ...[
              SizedBox(height: compact ? 4.h : 8.h),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 320.w),
                child: Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: compact ? 12.5.sp : 14.sp,
                    height: 1.5,
                  ),
                ),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              SizedBox(height: compact ? 14.h : 24.h),
              if (isError)
                OutlinedButton.icon(
                  onPressed: onAction,
                  icon: Icon(actionIcon, size: 18.sp),
                  label: Text(actionLabel!),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.borderStrong),
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 10.h,
                    ),
                    shape: const StadiumBorder(),
                  ),
                )
              else
                GradientButton(
                  label: actionLabel!,
                  icon: actionIcon,
                  onPressed: onAction,
                  height: compact ? 42 : 50,
                  expand: false,
                ),
            ],
            if (secondaryLabel != null && onSecondary != null) ...[
              SizedBox(height: 6.h),
              TextButton(
                onPressed: onSecondary,
                child: Text(
                  secondaryLabel!,
                  style: TextStyle(
                    color: AppColors.accentCyan,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Icon inside a gradient disc, wrapped by soft rings and a glow.
class _GlowOrb extends StatelessWidget {
  const _GlowOrb({
    required this.icon,
    required this.size,
    required this.accent,
    required this.isError,
  });

  final IconData icon;
  final double size;
  final Color accent;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final outer = size.r;
    final middle = outer * 0.78;
    final inner = outer * 0.56;

    return SizedBox(
      width: outer,
      height: outer,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer halo ring.
          Container(
            width: outer,
            height: outer,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withValues(alpha: 0.05),
              border: Border.all(color: accent.withValues(alpha: 0.12)),
            ),
          ),
          // Middle glass ring.
          Container(
            width: middle,
            height: middle,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.cardElevated.withValues(alpha: 0.8),
              border: Border.all(color: AppColors.cardBorder),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.18),
                  blurRadius: 28,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
          // Gradient core with the icon.
          Container(
            width: inner,
            height: inner,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: isError
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.errorColor.withValues(alpha: 0.9),
                        AppColors.accentPurple.withValues(alpha: 0.8),
                      ],
                    )
                  : const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.accentCyan, AppColors.accentPurple],
                    ),
            ),
            child: Icon(icon, color: Colors.white, size: inner * 0.5),
          ),
          // Small accent sparkles.
          PositionedDirectional(
            top: outer * 0.1,
            end: outer * 0.08,
            child: _Dot(size: outer * 0.07, color: AppColors.accentCyan),
          ),
          PositionedDirectional(
            bottom: outer * 0.14,
            start: outer * 0.04,
            child: _Dot(size: outer * 0.05, color: AppColors.accentPurple),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.6), blurRadius: 6)],
      ),
    );
  }
}
