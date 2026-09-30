import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';

/// Secondary (outlined, glass) button - the counterpart of [CustomBtn].
class CustomButtonWhite extends StatelessWidget {

  const CustomButtonWhite({
    required this.label,
    required this.onPressed,
    super.key,
    this.isUpperCase = false,
    this.borderRadius,
    this.fgColor,
    this.bgColor,
    this.borderColor,
    this.textStyle,
    this.isColor,
    this.colorBackground,
  });
  final String label;
  final VoidCallback onPressed;
  final bool isUpperCase;
  final double? borderRadius;
  final Color? bgColor;
  final Color? fgColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final bool? isColor;
  final Color? colorBackground;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: bgColor ?? AppColors.card,
        foregroundColor: fgColor ?? AppColors.textPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? Dimensions.r30),
        ),
        side: BorderSide(color: borderColor ?? AppColors.cardBorder),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
      child: Text(
        isUpperCase ? label.toUpperCase() : label,
        style: textStyle ?? CustomTextStyle.kBtnTextStyle,
      ),
    );
  }
}
