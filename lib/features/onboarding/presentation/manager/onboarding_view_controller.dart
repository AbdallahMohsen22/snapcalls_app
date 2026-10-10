part of '../views/onboarding_view.dart';

abstract class OnboardingViewController extends State<OnboardingView>
    with SingleTickerProviderStateMixin {
  /// Drives the hero illustration (waveform pulse, orbit drift, glow).
  late final AnimationController _heroController;

  @override
  void initState() {
    super.initState();
    _heroController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _heroController.dispose();
    super.dispose();
  }

  void _goToLogin() {
    Navigator.of(
      context,
    ).pushReplacementNamed(loginPageRoute, arguments: {"source": "onboarding"});
  }

  void _goToRegister() {
    Navigator.of(context).pushNamed(registerPageRoute);
  }
}
