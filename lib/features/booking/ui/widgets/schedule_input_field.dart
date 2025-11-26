import 'package:snapcalls_app/core/shared/widgets/custom_form_field.dart';
import 'package:flutter/material.dart';

class ScheduleInputField extends StatelessWidget {
  const ScheduleInputField({
    required this.label,
    required this.onTap,
    this.controller,
    this.suffix,
    super.key,
  });

  final String label;
  final VoidCallback onTap;
  final TextEditingController? controller;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AbsorbPointer(
        child: CustomFormField(
          stream: const Stream.empty(),
          controller: controller,
          hint: label,
          onChanged: (_) {},
          postIcon: suffix,
        ),
      ),
    );
  }
}
