import 'package:snapcalls_app/core/theme/app_colors.dart';
import 'package:snapcalls_app/core/helpers/spacing.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_form_field.dart';
import 'package:flutter/material.dart';

class CustomTextDate extends StatelessWidget {
  const CustomTextDate({
    required this.title,
    required this.label,
    required this.controller,
    super.key,
    this.enabled = true,
    this.showCursor = true,
  });
  final String title;
  final String label;
  final TextEditingController controller;
  final bool enabled;
  final bool showCursor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.textMuted,
          ),
        ),
        verticalSpace(6),
        CustomFormField(
          label: label,
          postIcon: const Icon(
            Icons.calendar_today,
            size: 20,
            color: AppColors.textMuted,
          ),
          onChanged: (value) {},
          controller: controller,
          stream: null,
        ),
      ],
    );
  }
}
