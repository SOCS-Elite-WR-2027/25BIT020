import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/routing/route_paths.dart';
import '../../core/utils/preferences_store.dart';
import '../../core/widgets/app_brand.dart';
import '../../core/widgets/disclaimer_banner.dart';

class _Slide {
  const _Slide(this.icon, this.title, this.body);
  final IconData icon;
  final String title;
  final String body;
}

const _slides = [
  _Slide(
    Icons.search_rounded,
    'Discover government services',
    'Browse curated Indian and Tamil Nadu schemes, understand eligibility and find official portals.',
  ),
  _Slide(
    Icons.checklist_rounded,
    'Prepare your documents',
    'Use a personal document checklist so you know what to gather before visiting an official portal.',
  ),
  _Slide(
    Icons.lock_outline_rounded,
    'Stay organized, privately',
    'Track your own application progress offline on this device. No login, no sensitive data collection.',
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.preferences});

  final PreferencesStore preferences;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _page = 0;

  Future<void> _finish() async {
    await widget.preferences.setOnboardingCompleted(true);
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(RoutePaths.home);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final slide = _slides[_page];
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSizes.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(onPressed: _finish, child: const Text('Skip')),
                  ),
                  const AppLogo(size: 64, showText: true),
                  const SizedBox(height: AppSizes.xl),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: Column(
                      key: ValueKey(_page),
                      children: [
                        Container(
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(slide.icon, size: 44, color: scheme.onPrimaryContainer),
                        ),
                        const SizedBox(height: AppSizes.lg),
                        Text(slide.title, textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: AppSizes.md),
                        Text(slide.body, textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant, height: 1.5)),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSizes.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_slides.length, (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _page == i ? 22 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _page == i ? scheme.primary : scheme.outlineVariant,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    )),
                  ),
                  const SizedBox(height: AppSizes.lg),
                  const DisclaimerBanner(compact: true),
                  const SizedBox(height: AppSizes.lg),
                  Row(
                    children: [
                      if (_page > 0)
                        TextButton(
                          onPressed: () => setState(() => _page--),
                          child: const Text('Back'),
                        ),
                      const Spacer(),
                      FilledButton(
                        onPressed: _page == _slides.length - 1
                            ? _finish
                            : () => setState(() => _page++),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.seed,
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                        ),
                        child: Text(_page == _slides.length - 1 ? 'Get Started' : 'Next'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
