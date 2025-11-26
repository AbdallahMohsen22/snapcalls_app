import 'package:snapcalls_app/core/utils/dimensions.dart';
import 'package:flutter/material.dart';

class StatusIndicator extends StatelessWidget {

  const StatusIndicator({
    super.key,
    this.containerColor,
    this.textColor,
    this.statusText,
  });
  final Color? containerColor;
  final Color? textColor;
  final String? statusText;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(
          Dimensions.r5,
        ),
      ),
      padding: const EdgeInsets.all(
        Dimensions.p5,
      ),
      child: Text(
        statusText!,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
