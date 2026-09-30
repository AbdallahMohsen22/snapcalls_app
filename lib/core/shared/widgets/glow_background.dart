import 'package:flutter/material.dart';
import 'package:snapcalls_app/core/theme/app_colors.dart';

/// {@template glow_background}
/// Deep-navy vertical gradient with two soft cyan/purple glows, matching the
/// call screens. Wrap a screen body (or pass as a [Scaffold] body) to give it
/// the branded backdrop.
/// {@endtemplate}
class GlowBackground extends StatelessWidget {
  /// {@macro glow_background}
  const GlowBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
      child: Stack(
        children: [
          const Positioned(
            top: -140,
            left: -100,
            child: _Glow(color: AppColors.accentCyan, size: 320),
          ),
          const Positioned(
            top: 120,
            right: -140,
            child: _Glow(color: AppColors.accentPurple, size: 300),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withValues(alpha: 0.14),
              color.withValues(alpha: 0),
            ],
          ),
        ),
      ),
    );
  }
}
