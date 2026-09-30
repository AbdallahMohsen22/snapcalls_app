import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
  }) {
    final resolvedType = type ?? ToastificationType.info;
    toastification.show(
      context: this,
      type: resolvedType,
      style: ToastificationStyle.fillColored,
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      description: description != null ? Text(description) : null,
      alignment: Alignment.bottomCenter,
      autoCloseDuration:
          duration ??
          (resolvedType == ToastificationType.error
              ? const Duration(seconds: 6)
              : const Duration(seconds: 4)),
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(
              begin: 0.85,
              end: 1,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutBack)),
            child: child,
          ),
        );
      },
      foregroundColor: textColor ?? Colors.white,
      borderRadius: BorderRadius.circular(Dimensions.r15),
      margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      boxShadow: [
        BoxShadow(
          color: resolvedType.color.withValues(alpha: 0.35),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
      closeButtonShowType: CloseButtonShowType.onHover,
      applyBlurEffect: true,
      showProgressBar: true,
      closeOnClick: true,
      dragToClose: true,
    );
  }

  /// Shortcut for a success toast - `message` is the description, with a
  /// localized "Success" title unless overridden.
  void showSuccessSnackBar(String message, {String? title}) {
    defaultSnackBar(
      title: title ?? tr.success,
      description: message,
      type: ToastificationType.success,
    );
  }

  /// Shortcut for an error toast - `message` is the description, with a
  /// localized "Error" title unless overridden. This is what almost every
  /// existing `ScaffoldMessenger...showSnackBar(SnackBar(content: Text(...)))`
  /// call site should become.
  void showErrorSnackBar(String message, {String? title}) {
    defaultSnackBar(
      title: title ?? tr.error,
      description: message,
      type: ToastificationType.error,
    );
  }

  /// Shortcut for a warning toast.
  void showWarningSnackBar(String message, {String? title}) {
    defaultSnackBar(
      title: title ?? tr.warning,
      description: message,
      type: ToastificationType.warning,
    );
  }

  /// Shortcut for a plain info toast - no generic "Info" label exists in
  /// the app's copy, so `message` is shown as the title itself.
  void showInfoSnackBar(String message, {String? title}) {
    defaultSnackBar(
      title: title ?? message,
      description: title != null ? message : null,
      type: ToastificationType.info,
    );
  }

  double get queryWidth => MediaQuery.of(this).size.width;

  double get queryHeight => MediaQuery.of(this).size.height;

  TextScaler get queryText => MediaQuery.of(this).textScaler;
}
