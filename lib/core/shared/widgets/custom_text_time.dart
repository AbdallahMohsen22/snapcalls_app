import 'package:snapcalls_app/core/helpers/spacing.dart';
import 'package:snapcalls_app/core/shared/widgets/custom_form_field.dart';
import 'package:flutter/material.dart';


class CustomTextTime extends StatelessWidget {
  const CustomTextTime({
    super.key,
    required this.title,
    required this.label,
    required this.controller,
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
            color: Color.fromARGB(255, 176, 176, 176),
          ),
        ),
        verticalSpace(6),
        CustomFormField(
          label: label,
          postIcon: const Icon(Icons.access_time, size: 20,color: Colors.grey,),
          onChanged: (value) {},
          controller: controller, stream: null,
        ),
      ],
    );
  }
}
