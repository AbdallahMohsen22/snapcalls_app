import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';

class CustomColors {

  factory CustomColors._light() {
    return const CustomColors._(
      primaryColor: AppColors.primaryWhite,
      secondaryColor: AppColors.secondaryGold,
      accentColor: AppColors.accentGreen,
      black: AppColors.textPrimary,
      errorColor: AppColors.errorColor,
      warningColor: AppColors.warningColor,
      successColor: AppColors.successColor,
      onPrimary: AppColors.onPrimary,
      onPrimaryVariant: AppColors.onPrimaryVariant,
      onPrimarySubtitle: AppColors.onPrimarySubtitle,
      onPrimaryDark: AppColors.onPrimaryDark,
      onSecondary: AppColors.onSecondary,
    );
  }

  factory CustomColors._dark() {
    return const CustomColors._(
      primaryColor: AppColors.primaryWhite,
      secondaryColor: AppColors.secondaryGold,
      accentColor: AppColors.accentGreen,
      black: AppColors.textPrimary,
      errorColor: AppColors.errorColor,
      warningColor: AppColors.warningColor,
      successColor: AppColors.successColor,
      onPrimary: AppColors.onPrimary,
      onPrimaryVariant: AppColors.onPrimaryVariant,
      onPrimarySubtitle: AppColors.onPrimarySubtitle,
      onPrimaryDark: AppColors.onPrimaryDark,
      onSecondary: AppColors.onSecondary,
    );
  }
  const CustomColors._({
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
    required this.black,
    required this.errorColor,
    required this.warningColor,
    required this.successColor,
    required this.onPrimary,
    required this.onPrimaryVariant,
    required this.onPrimarySubtitle,
    required this.onPrimaryDark,
    required this.onSecondary,
  });

  final MaterialColor primaryColor;
  final MaterialColor secondaryColor;
  final MaterialColor accentColor;
  final Color black;
  final Color errorColor;
  final Color warningColor;
  final Color successColor;
  final Color onPrimary;
  final Color onPrimaryVariant;
  final Color onPrimarySubtitle;
  final Color onPrimaryDark;
  final Color onSecondary;
}

extension CustomColorsExtension on ThemeData {
  CustomColors get customColors {
    if (brightness == Brightness.dark) return CustomColors._dark();
    return CustomColors._light();
  }
}
