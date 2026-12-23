import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/constants/app_strings.dart';
import 'core/routing/route_paths.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/preferences_store.dart';
import 'data/repositories/reference_data_repository.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/services/catalogue_controller.dart';
import 'features/splash/splash_screen.dart';
import 'shared/widgets/app_shell.dart';
import 'features/profile/about_screen.dart';
import 'features/profile/privacy_policy_screen.dart';

class ApplyaApp extends StatefulWidget {
  const ApplyaApp({super.key, required this.preferences});

  final PreferencesStore preferences;

  @override
  State<ApplyaApp> createState() => _ApplyaAppState();
}

class _ApplyaAppState extends State<ApplyaApp> {
  static ThemeMode _parse(String value) => switch (value) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };

  ThemeMode _themeMode = ThemeMode.system;
  late final CatalogueController _catalogue = CatalogueController(widget.preferences);

  @override
  void initState() {
    super.initState();
    _themeMode = _parse(widget.preferences.themeMode);
    // Memoized bundle load; also called in main() before runApp.
    unawaited(ReferenceDataRepository.instance.load());
  }

  void setThemeMode(ThemeMode mode) {
    final name = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    widget.preferences.setThemeMode(name);
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      supportedLocales: const [Locale('en'), Locale('ta')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) => CatalogueScope(
        controller: _catalogue,
        child: child ?? const SizedBox.shrink(),
      ),
      initialRoute: RoutePaths.splash,
      routes: {
        RoutePaths.splash: (_) => SplashScreen(preferences: widget.preferences),
        RoutePaths.onboarding: (_) => OnboardingScreen(preferences: widget.preferences),
        RoutePaths.home: (_) => AppShell(tabIndex: 0, preferences: widget.preferences, onThemeChanged: setThemeMode),
        RoutePaths.about: (_) => const AboutScreen(),
        RoutePaths.privacy: (_) => const PrivacyPolicyScreen(),
      },
      onGenerateRoute: (settings) {
        // Secondary routes are pushed above the main shell.
        if (settings.name != null && settings.name!.startsWith('/')) {
          final index = _tabIndexFor(settings.name!);
          if (index != null) {
            return MaterialPageRoute(
              builder: (_) => AppShell(
                tabIndex: index,
                preferences: widget.preferences,
                onThemeChanged: setThemeMode,
              ),
            );
          }
        }
        return null;
      },
    );
  }

  int? _tabIndexFor(String route) => switch (route) {
        RoutePaths.services => 1,
        RoutePaths.tracker => 2,
        RoutePaths.favourites => 3,
        RoutePaths.profile => 4,
        _ => null,
      };
}
