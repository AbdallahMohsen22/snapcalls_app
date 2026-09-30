import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/features/calls/ui/widgets/call_theme.dart';

/// The glowing avatar with concentric pulsing ripple rings used on both the
/// outgoing ("waiting for answer") and incoming ("ringing") call screens.
/// [active] renders a brighter/more saturated glow, matching the receiver
/// screen in the design (vs. the caller's slightly dimmer waiting state).
class CallAvatarRing extends StatefulWidget {
  const CallAvatarRing({
    required this.avatarUrl,
    this.size = 120,
    this.active = false,
    super.key,
  });

  final String avatarUrl;
  final double size;
  final bool active;

  @override
  State<CallAvatarRing> createState() => _CallAvatarRingState();
}

class _CallAvatarRingState extends State<CallAvatarRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final diameter = widget.size.r;
    final glowAlpha = widget.active ? 0.55 : 0.35;

    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return SizedBox(
          width: diameter * 1.8,
          height: diameter * 1.8,
          child: Stack(
            alignment: Alignment.center,
            children: [
              for (int i = 1; i <= 3; i++)
                Transform.scale(
                  scale: 1 + (_pulseController.value * 0.55 * i / 3),
                  child: Container(
                    width: diameter,
                    height: diameter,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: CallTheme.cyan.withValues(
                          alpha: glowAlpha * (1 - _pulseController.value),
                        ),
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              child!,
            ],
          ),
        );
      },
      child: Container(
        width: diameter,
        height: diameter,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: CallTheme.accentGradient,
          boxShadow: [
            BoxShadow(
              color: CallTheme.cyan.withValues(alpha: glowAlpha),
              blurRadius: widget.active ? 28 : 18,
              spreadRadius: widget.active ? 2 : 0,
            ),
          ],
        ),
        child: ClipOval(
          child: Container(
            color: CallTheme.card,
            child: widget.avatarUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: widget.avatarUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(color: CallTheme.cyan),
                    ),
                    errorWidget: (context, url, error) => Icon(
                      Icons.person,
                      size: widget.size.r * 0.5,
                      color: CallTheme.textMuted,
                    ),
                  )
                : Icon(
                    Icons.person,
                    size: widget.size.r * 0.5,
                    color: CallTheme.textMuted,
                  ),
          ),
        ),
      ),
    );
  }
}
