import 'package:flutter/material.dart';

/// Color palette for the redesigned call screens (outgoing/incoming/in-call).
/// Deliberately a dark theme distinct from the rest of the (light) app.
class CallTheme {
  const CallTheme._();

  static const Color background = Color(0xFF0A0E27);
  static const Color card = Color(0xFF141B36);
  static const Color cardBorder = Color(0xFF232B4D);
  static const Color cyan = Color(0xFF4FC3F7);
  static const Color purple = Color(0xFF7C4DFF);
  static const Color accept = Color(0xFF34C759);
  static const Color reject = Color(0xFFFF3B5C);
  static const Color textPrimary = Colors.white;
  static const Color textMuted = Color(0xFF8B93B8);

  static const LinearGradient accentGradient = LinearGradient(
    colors: [cyan, purple],
  );
}
