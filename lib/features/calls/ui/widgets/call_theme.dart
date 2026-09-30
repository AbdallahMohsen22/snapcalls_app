import 'package:flutter/material.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';

/// Color palette for the call screens (outgoing/incoming/in-call). Aliases
/// of the app-wide [AppColors] so the call UI and the rest of the app stay in
/// sync.
class CallTheme {
  const CallTheme._();

  static const Color background = AppColors.background;
  static const Color card = AppColors.card;
  static const Color cardBorder = AppColors.cardBorder;
  static const Color cyan = AppColors.accentCyan;
  static const Color purple = AppColors.accentPurple;
  static const Color accept = AppColors.accept;
  static const Color reject = AppColors.reject;
  static const Color textPrimary = AppColors.textPrimary;
  static const Color textMuted = AppColors.textMuted;

  static const LinearGradient accentGradient = AppColors.accentGradient;
}
