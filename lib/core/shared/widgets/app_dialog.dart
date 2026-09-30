import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';

/// {@template app_dialog}
/// Unified modern dialog shell used across the app: rounded card, responsive
/// max width/height, keyboard-aware scrolling and an optional header with a
/// localized, tooltip-enabled close button.
/// {@endtemplate}
class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    this.title,
    this.subtitle,
    this.icon,
    this.showCloseButton = true,
    this.onClose,
    required this.child,
    this.actions,
    this.scrollable = true,
    this.maxWidth,
    this.padding,
  });

  final String? title;
  final String? subtitle;
  final Widget? icon;
  final bool showCloseButton;
  final VoidCallback? onClose;
  final Widget child;
  final Widget? actions;
  final bool scrollable;
  final double? maxWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final width = maxWidth ?? math.min(480.w, screenSize.width - 32.w);

    final body = Padding(
      padding: padding ?? EdgeInsets.fromLTRB(22.w, 20.h, 22.w, 22.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            _AppDialogHeader(
              title: title!,
              subtitle: subtitle,
              icon: icon,
              showCloseButton: showCloseButton,
              onClose: onClose,
            ),
            SizedBox(height: 18.h),
            Container(height: 1, color: AppColors.cardBorder),
            SizedBox(height: 18.h),
          ],
          child,
          if (actions != null) ...[
            SizedBox(height: 22.h),
            actions!,
          ],
        ],
      ),
    );

    // Custom shadow instead of the flat platform-default Dialog shadow, so
    // the card reads as properly elevated above the barrel-darkened
    // background rather than just having rounded corners.
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: width,
          maxHeight: screenSize.height * 0.88,
        ),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.cardElevated, AppColors.card],
          ),
          borderRadius: BorderRadius.circular(Dimensions.r24),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: AppColors.backgroundDeep.withValues(alpha: 0.6),
              blurRadius: 40,
              offset: const Offset(0, 16),
            ),
            BoxShadow(
              color: AppColors.accentPurple.withValues(alpha: 0.08),
              blurRadius: 60,
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: scrollable
            ? SingleChildScrollView(
                padding: EdgeInsets.only(bottom: viewInsets.bottom),
                child: body,
              )
            : body,
      ),
    );
  }
}

class _AppDialogHeader extends StatelessWidget {
  const _AppDialogHeader({
    required this.title,
    required this.showCloseButton,
    this.subtitle,
    this.icon,
    this.onClose,
  });

  final String title;
  final String? subtitle;
  final Widget? icon;
  final bool showCloseButton;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Container(
            width: 44.w,
            height: 44.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.accentCyan.withValues(alpha: 0.2),
                  AppColors.accentPurple.withValues(alpha: 0.12),
                ],
              ),
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: AppColors.accentCyan.withValues(alpha: 0.25),
              ),
            ),
            child: icon,
          ),
          SizedBox(width: 14.w),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: CustomTextStyle.kTextStyleF17.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              if (subtitle != null) ...[
                SizedBox(height: 4.h),
                Text(
                  subtitle!,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (showCloseButton)
          Padding(
            padding: EdgeInsetsDirectional.only(start: 4.w),
            child: SizedBox(
              width: 32.w,
              height: 32.w,
              child: CloseButton(
                onPressed: onClose ?? () => Navigator.of(context).maybePop(),
                color: AppColors.textMuted,
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.surface,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// {@template app_dialog_actions}
/// Unified confirm/cancel footer for [AppDialog]s. Wraps each button in a
/// [Tooltip] so icon-dense, RTL-heavy dialogs stay understandable.
/// {@endtemplate}
class AppDialogActions extends StatelessWidget {
  const AppDialogActions({
    super.key,
    required this.confirmLabel,
    required this.onConfirm,
    this.cancelLabel,
    this.onCancel,
    this.isLoading = false,
    this.confirmTooltip,
    this.cancelTooltip,
  });

  final String confirmLabel;
  final VoidCallback? onConfirm;
  final String? cancelLabel;
  final VoidCallback? onCancel;
  final bool isLoading;
  final String? confirmTooltip;
  final String? cancelTooltip;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (cancelLabel != null) ...[
          Expanded(
            child: Tooltip(
              message: cancelTooltip ?? cancelLabel!,
              child: OutlinedButton(
                onPressed: isLoading
                    ? null
                    : (onCancel ?? () => Navigator.of(context).maybePop()),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textSecondary,
                  backgroundColor: AppColors.surface,
                  side: const BorderSide(color: AppColors.cardBorder),
                  minimumSize: Size.fromHeight(48.h),
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  cancelLabel!,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
        ],
        Expanded(
          child: Tooltip(
            message: confirmTooltip ?? confirmLabel,
            child: GradientButton(
              label: confirmLabel,
              onPressed: onConfirm,
              isLoading: isLoading,
              height: 48,
              textStyle: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// {@template app_field_label}
/// Small caption label placed above a [CustomFormField] inside an
/// [AppDialog], kept as a shared widget so every dialog's form fields read
/// consistently.
/// {@endtemplate}
class AppFieldLabel extends StatelessWidget {
  const AppFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        text,
        style: CustomTextStyle.kTextStyleF12.copyWith(
          color: AppColors.textMuted,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
