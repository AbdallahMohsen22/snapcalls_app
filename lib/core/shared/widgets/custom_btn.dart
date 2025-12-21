import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core.dart';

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
    this.btnStyle, this.isColor, this.colorBackground,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading == true) {
      return Container(
        height: 56.h,
        alignment: Alignment.center,
        child: const CircularProgressIndicator(
          color: AppColors.primaryColor,
          strokeWidth: 2.5,
        ),
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: btnStyle ?? ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.r),
          side: const BorderSide(
            color: Colors.transparent,
            width: 1,
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 16.h,
        ),
        elevation: 2,
      ),
      child: Text(
        isUpperCase ? label.toUpperCase() : label,
        style: textStyle ?? CustomTextStyle.regular.copyWith(color: AppColors.primaryWhite),
        // textAlign: TextAlign.center,
      ),
    );
  }
}
