import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:applya/app.dart';
import 'package:applya/core/utils/preferences_store.dart';
import 'package:applya/core/widgets/search_field.dart';

class _FakePreferences implements PreferencesStore {
  String theme = 'system';
  bool onboarding = false;
  String name = '';
  List<String> favourites = const [];
  List<String> recentlyViewed = const [];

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

  @override
  List<String> get favouriteServiceIds => favourites;
  @override
  Future<void> setFavouriteServiceIds(List<String> ids) async =>
      favourites = List.unmodifiable(ids);

  @override
  List<String> get recentlyViewedServiceIds => recentlyViewed;
  @override
  Future<void> setRecentlyViewedServiceIds(List<String> ids) async =>
      recentlyViewed = List.unmodifiable(ids);
}

Future<void> _pumpApp(WidgetTester tester, {required _FakePreferences prefs}) async {
  await tester.pumpWidget(ApplyaApp(preferences: prefs));
  await tester.pump(const Duration(milliseconds: 1200));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Applya launches into onboarding and reaches dashboard', (tester) async {
    final prefs = _FakePreferences();
    await _pumpApp(tester, prefs: prefs);

    expect(find.text('Your Government Services, Simplified.'), findsWidgets);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Quick access'), findsOneWidget);
    expect(find.text('Browse by category'), findsOneWidget);
    expect(find.text('Popular services'), findsOneWidget);
    expect(find.textContaining('17 services · Official sources checked 2026-12-23'), findsOneWidget);
    expect(find.textContaining('not affiliated with or endorsed by any government authority'), findsOneWidget);
  });

  testWidgets('Bottom navigation switches between five destinations', (tester) async {
    final prefs = _FakePreferences()..onboarding = true;
    await _pumpApp(tester, prefs: prefs);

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
    await _pumpApp(tester, prefs: prefs);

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

  testWidgets('Services directory shows verified catalogue and search filters', (tester) async {
    final prefs = _FakePreferences()..onboarding = true;
    await _pumpApp(tester, prefs: prefs);
    await tester.tap(find.text('Services'));
    await tester.pumpAndSettle();

    expect(find.text('17 services'), findsOneWidget);
    expect(find.text('All (17)'), findsOneWidget);
    expect(find.textContaining('Official sources checked 2026-12-23'), findsOneWidget);
    await tester.enterText(find.byType(SearchField), 'PMAY-Gramin');
    await tester.pumpAndSettle();
    expect(find.text('1 service'), findsOneWidget);
    expect(find.text('Needs verification'), findsWidgets);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('17 services'), findsOneWidget);

    await tester.enterText(find.byType(SearchField), 'Udyam');
    await tester.pumpAndSettle();
    expect(find.text('1 service'), findsOneWidget);
    expect(find.textContaining('MSME Udyam Registration'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('17 services'), findsOneWidget);

    await tester.tap(find.text('Tamil Nadu'));
    await tester.pumpAndSettle();
    expect(find.text('5 services'), findsOneWidget);
  });

  testWidgets('Service details, favourites and recently viewed work offline', (tester) async {
    final prefs = _FakePreferences()..onboarding = true;
    await _pumpApp(tester, prefs: prefs);
    await tester.tap(find.text('Services'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(SearchField), 'Udyam');
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('MSME Udyam Registration'));
    await tester.pumpAndSettle();

    expect(find.text('Open official portal'), findsOneWidget);
    expect(find.text('Official sources'), findsOneWidget);
    expect(find.textContaining('never submits an application for you'), findsOneWidget);
    expect(prefs.recentlyViewed, contains('udyam'));

    await tester.tap(find.byTooltip('Save to favourites'));
    await tester.pumpAndSettle();
    expect(prefs.favourites, contains('udyam'));

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favourites'));
    await tester.pumpAndSettle();
    expect(find.textContaining('MSME Udyam Registration'), findsOneWidget);
  });
}
