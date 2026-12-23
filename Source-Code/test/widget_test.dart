import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:applya/app.dart';
import 'package:applya/core/utils/preferences_store.dart';

class _FakePreferences implements PreferencesStore {
  String theme = 'system';
  bool onboarding = false;
  String name = '';

  @override
  Future<void> init() async {}

  @override
  String get themeMode => theme;
  @override
  Future<void> setThemeMode(String value) async => theme = value;

  @override
  bool get onboardingCompleted => onboarding;
  @override
  Future<void> setOnboardingCompleted(bool value) async => onboarding = value;

  @override
  String get displayName => name;
  @override
  Future<void> setDisplayName(String value) async => name = value;
}

void main() {
  testWidgets('Applya launches into onboarding and reaches dashboard', (tester) async {
    final prefs = _FakePreferences();
    await tester.pumpWidget(ApplyaApp(preferences: prefs));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(find.text('Your Government Services, Simplified.'), findsWidgets);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Quick access'), findsOneWidget);
    expect(find.text('Browse by category'), findsOneWidget);
    expect(find.text('Popular services'), findsOneWidget);
    expect(find.textContaining('not affiliated with or endorsed by any government authority'), findsOneWidget);
  });

  testWidgets('Bottom navigation switches between five destinations', (tester) async {
    final prefs = _FakePreferences()..onboarding = true;
    await tester.pumpWidget(ApplyaApp(preferences: prefs));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    expect(find.text('Quick access'), findsOneWidget);
    await tester.tap(find.text('Services'));
    await tester.pumpAndSettle();
    expect(find.text('Government Services'), findsOneWidget);

    await tester.tap(find.text('Tracker'));
    await tester.pumpAndSettle();
    expect(find.text('Application Tracker'), findsOneWidget);

    await tester.tap(find.text('Favourites'));
    await tester.pumpAndSettle();
    expect(find.text('No saved services'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Profile & Settings'), findsOneWidget);
  });

  testWidgets('Theme can be switched to dark mode and About screen opens', (tester) async {
    final prefs = _FakePreferences()..onboarding = true;
    await tester.pumpWidget(ApplyaApp(preferences: prefs));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(prefs.theme, 'dark');
    expect(Theme.of(tester.element(find.text('Profile & Settings'))).brightness, Brightness.dark);

    await tester.tap(find.text('About Applya'));
    await tester.pumpAndSettle();
    expect(find.text('What Applya does'), findsOneWidget);
  });
}
