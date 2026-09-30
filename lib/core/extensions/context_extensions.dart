import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:toastification/toastification.dart';

extension ContextExtensions on BuildContext {
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  Future<T?> pushReplacementNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this)
        .pushReplacementNamed(routeName, arguments: arguments);
  }

  Future<T?> pushNamedAndRemoveUntil<T>(String routeName,
      {required RoutePredicate predicate, Object? arguments}) {
    return Navigator.of(this)
        .pushNamedAndRemoveUntil(routeName, predicate, arguments: arguments);
  }

  void pop() => Navigator.of(this).pop();

  ScaffoldMessengerState get scaffoldMessenger => ScaffoldMessenger.of(this);

  /// The single unified toast/snackbar entry point for the whole app - every
  /// screen should go through this (or the `show*SnackBar` shortcuts below)
  /// rather than calling `ScaffoldMessenger.of(context).showSnackBar(...)`
  /// directly, so notifications look and behave consistently everywhere.
  void defaultSnackBar({
    required String title,
    String? description,
    ToastificationType? type,
    Color? textColor,
    Duration? duration,
    AlignmentGeometry? alignment,
    bool showProgressBar = true,
  }) {
    final resolvedType = type ?? ToastificationType.info;
    final resolvedDuration = duration ??
        (resolvedType == ToastificationType.error
            ? const Duration(seconds: 5)
            : const Duration(seconds: 4));
    final targetAlignment = alignment ?? Alignment.topCenter;

    toastification.showCustom(
      context: this,
      alignment: targetAlignment,
      autoCloseDuration: resolvedDuration,
      dismissDirection: DismissDirection.horizontal,
      animationDuration: const Duration(milliseconds: 320),
      animationBuilder: (context, animation, animAlignment, child) {
        final isTop = targetAlignment is! Alignment || targetAlignment.y <= 0;
        final beginOffset =
            isTop ? const Offset(0, -0.6) : const Offset(0, 0.6);

        return SlideTransition(
          position: Tween<Offset>(
            begin: beginOffset,
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
          ),
          child: FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            ),
            child: ScaleTransition(
              scale: Tween<double>(
                begin: 0.95,
                end: 1,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                ),
              ),
              child: child,
            ),
          ),
        );
      },
      builder: (context, holder) {
        final isTop = targetAlignment is! Alignment || targetAlignment.y <= 0;

        return SafeArea(
          top: isTop,
          bottom: !isTop,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: isTop ? 8.h : 16.h,
            ),
            child: AppToastWidget(
              title: title,
              description: description,
              type: resolvedType,
              duration: resolvedDuration,
              showProgressBar: showProgressBar,
              customColor: textColor,
              onClose: () => toastification.dismiss(holder),
            ),
          ),
        );
      },
    );
  }

  /// Shortcut for a success toast - `message` is the description, with a
  /// localized "Success" title unless overridden.
  void showSuccessSnackBar(
    String message, {
    String? title,
    Duration? duration,
    AlignmentGeometry? alignment,
  }) {
    defaultSnackBar(
      title: title ?? tr.success,
      description: message,
      type: ToastificationType.success,
      duration: duration,
      alignment: alignment,
    );
  }

  /// Shortcut for an error toast - `message` is the description, with a
  /// localized "Error" title unless overridden.
  void showErrorSnackBar(
    String message, {
    String? title,
    Duration? duration,
    AlignmentGeometry? alignment,
  }) {
    defaultSnackBar(
      title: title ?? tr.error,
      description: message,
      type: ToastificationType.error,
      duration: duration,
      alignment: alignment,
    );
  }

  /// Shortcut for a warning toast.
  void showWarningSnackBar(
    String message, {
    String? title,
    Duration? duration,
    AlignmentGeometry? alignment,
  }) {
    defaultSnackBar(
      title: title ?? tr.warning,
      description: message,
      type: ToastificationType.warning,
      duration: duration,
      alignment: alignment,
    );
  }

  /// Shortcut for a plain info toast.
  void showInfoSnackBar(
    String message, {
    String? title,
    Duration? duration,
    AlignmentGeometry? alignment,
  }) {
    defaultSnackBar(
      title: title ?? message,
      description: title != null ? message : null,
      type: ToastificationType.info,
      duration: duration,
      alignment: alignment,
    );
  }

  double get queryWidth => MediaQuery.of(this).size.width;

  double get queryHeight => MediaQuery.of(this).size.height;

  TextScaler get queryText => MediaQuery.of(this).textScaler;
}
