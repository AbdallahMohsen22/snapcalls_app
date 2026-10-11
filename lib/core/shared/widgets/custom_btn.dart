import 'package:flutter/material.dart';

import '../../core.dart';

/// Primary app button. Renders the accent-gradient [GradientButton] unless a
/// custom [btnStyle] is supplied, in which case a themed [ElevatedButton] is
/// used instead.
class CustomBtn extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isUpperCase;
  final bool? isLoading;
  final double? borderRadius;
  final Color? bgColor;
  final Color? fgColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final ButtonStyle? btnStyle;
  final bool? isColor;
  final Color? colorBackground;

  const CustomBtn({
    required this.label,
    required this.onPressed,
    super.key,
    this.isUpperCase = false,
    this.borderRadius,
    this.isLoading,
    this.fgColor,
    this.bgColor,
    this.borderColor,
    this.textStyle,
    this.btnStyle,
    this.isColor,
    this.colorBackground,
  });

  @override
  Widget build(BuildContext context) {
    final text = isUpperCase ? label.toUpperCase() : label;

    if (btnStyle != null) {
      return ElevatedButton(
        onPressed: isLoading == true ? null : onPressed,
        style: btnStyle,
        child: Text(text, style: textStyle),
      );
    }

    return GradientButton(
      label: text,
      onPressed: onPressed,
      isLoading: isLoading ?? false,
      color: bgColor,
      textStyle: textStyle?.copyWith(
        color: fgColor ?? AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
