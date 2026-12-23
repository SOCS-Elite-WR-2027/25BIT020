import 'package:flutter/material.dart';
import '../../core/routing/route_paths.dart';
import '../../core/utils/preferences_store.dart';
import '../../core/widgets/app_brand.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.preferences});

  final PreferencesStore preferences;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    if (!mounted) return;
    final next = widget.preferences.onboardingCompleted
        ? RoutePaths.home
        : RoutePaths.onboarding;
    if (next == RoutePaths.home) {
      Navigator.of(context).pushReplacementNamed(next);
    } else {
      Navigator.of(context).pushReplacementNamed(next);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: scheme.surface,
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: const AppLogo(size: 92, showText: true),
        ),
      ),
    );
  }
}
