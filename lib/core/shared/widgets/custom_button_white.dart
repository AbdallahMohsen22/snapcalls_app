import 'package:snapcalls_app/core/core.dart';
import 'package:flutter/material.dart';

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
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: fgColor ?? Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 4),
          side: BorderSide(
            color: borderColor ?? AppColors.primaryColor,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        elevation: 2,
      ),
      child: Text(
        isUpperCase ? label.toUpperCase() : label,
        style: textStyle ?? CustomTextStyle.kBtnWhiteTextStyle,
      ),
    );
  }
}
