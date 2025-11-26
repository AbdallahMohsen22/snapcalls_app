import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/theme/app_text_styles.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.stream,
    required this.condition,
    required this.label,
    required this.onPressed,
    super.key,
    this.isUpperCase = false,
    this.textStyle,
  });
  final Stream stream;
  final bool condition;
  final String label;
  final VoidCallback onPressed;
  final bool isUpperCase;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: stream,
      builder: (context, snapshot) {
        return ConditionalBuilder(
          condition: condition,
          builder: (context) => ElevatedButton(
            onPressed: snapshot.hasData ? onPressed : null,
            child: Text(
              isUpperCase ? label.toUpperCase() : label,
              style: textStyle ?? CustomTextStyle.kBtnTextStyle,
              // textAlign: TextAlign.center,
            ),
          ),
          fallback: (context) => const Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          ),
        );
      },
    );
  }
}
