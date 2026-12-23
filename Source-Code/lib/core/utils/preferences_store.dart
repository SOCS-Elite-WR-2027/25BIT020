import 'package:shared_preferences/shared_preferences.dart';

class PreferencesStore {
  static const _keyTheme = 'theme_mode';
  static const _keyOnboarding = 'onboarding_completed';
  static const _keyDisplayName = 'display_name';

  late final SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String get themeMode => _prefs.getString(_keyTheme) ?? 'system';
  Future<void> setThemeMode(String value) => _prefs.setString(_keyTheme, value);

  bool get onboardingCompleted => _prefs.getBool(_keyOnboarding) ?? false;
  Future<void> setOnboardingCompleted(bool value) =>
      _prefs.setBool(_keyOnboarding, value);

  String get displayName => _prefs.getString(_keyDisplayName) ?? '';
  Future<void> setDisplayName(String value) =>
      _prefs.setString(_keyDisplayName, value);
}
