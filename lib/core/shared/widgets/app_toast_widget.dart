import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:toastification/toastification.dart';

/// A premium, modern dark-themed toast / notification widget designed
/// to match the SnapCalls design system with glassmorphism, neon status glow,
/// refined typography, and an animated progress bar.
class AppToastWidget extends StatelessWidget {
  const AppToastWidget({
    required this.title,
    this.description,
    this.type = ToastificationType.info,
    this.onClose,
    this.duration,
    this.showProgressBar = true,
    this.showCloseButton = true,
    this.customColor,
    this.customIcon,
    super.key,
  });

  final String title;
  final String? description;
  final ToastificationType type;
  final VoidCallback? onClose;
  final Duration? duration;
  final bool showProgressBar;
  final bool showCloseButton;
  final Color? customColor;
  final IconData? customIcon;

  Color get _statusColor {
    if (customColor != null) return customColor!;
    return switch (type) {
      ToastificationType.success => AppColors.accept,
      ToastificationType.error => AppColors.errorColor,
      ToastificationType.warning => AppColors.warningColor,
      ToastificationType.info => AppColors.accentCyan,
      _ => AppColors.accentCyan,
    };
  }

  IconData get _icon {
    if (customIcon != null) return customIcon!;
    return switch (type) {
      ToastificationType.success => Icons.check_circle_rounded,
      ToastificationType.error => Icons.error_outline_rounded,
      ToastificationType.warning => Icons.warning_amber_rounded,
      ToastificationType.info => Icons.info_outline_rounded,
      _ => Icons.info_outline_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor;
    final icon = _icon;
    final hasDescription = description != null && description!.trim().isNotEmpty;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF1B2436),
                Color(0xFF0F172A),
              ],
            ),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: statusColor.withValues(alpha: 0.35),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: statusColor.withValues(alpha: 0.2),
                blurRadius: 18,
                spreadRadius: -2,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 14.w,
                  vertical: hasDescription ? 12.h : 10.h,
                ),
                child: Row(
                  children: [
                    // Glowing status icon badge
                    Container(
                      width: 40.r,
                      height: 40.r,
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          radius: 0.8,
                          colors: [
                            statusColor.withValues(alpha: 0.25),
                            statusColor.withValues(alpha: 0.08),
                          ],
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: statusColor.withValues(alpha: 0.4),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: statusColor.withValues(alpha: 0.25),
                            blurRadius: 10,
                            spreadRadius: -1,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(
                          icon,
                          color: statusColor,
                          size: 22.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Title & Description
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.2,
                            ),
                          ),
                          if (hasDescription) ...[
                            SizedBox(height: 3.h),
                            Text(
                              description!,
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                              style: CustomTextStyle.kTextStyleF12.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w400,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    // Optional close button
                    if (showCloseButton && onClose != null) ...[
                      SizedBox(width: 8.w),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onClose,
                          borderRadius: BorderRadius.circular(20.r),
                          child: Padding(
                            padding: EdgeInsets.all(6.r),
                            child: Icon(
                              Icons.close_rounded,
                              size: 18.sp,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              // Dynamic progress bar indicator at bottom
              if (showProgressBar && duration != null)
                _AnimatedToastProgressBar(
                  duration: duration!,
                  color: statusColor,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedToastProgressBar extends StatefulWidget {
  const _AnimatedToastProgressBar({
    required this.duration,
    required this.color,
  });

  final Duration duration;
  final Color color;

  @override
  State<_AnimatedToastProgressBar> createState() =>
      _AnimatedToastProgressBarState();
}

class _AnimatedToastProgressBarState extends State<_AnimatedToastProgressBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..reverse(from: 1);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return ClipRRect(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(16.r),
            bottomRight: Radius.circular(16.r),
          ),
          child: Container(
            height: 2.5.h,
            width: double.infinity,
            color: widget.color.withValues(alpha: 0.12),
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: _controller.value.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      widget.color.withValues(alpha: 0.5),
                      widget.color,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withValues(alpha: 0.5),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
