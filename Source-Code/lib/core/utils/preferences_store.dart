import 'package:shared_preferences/shared_preferences.dart';

class PreferencesStore {
  static const _keyTheme = 'theme_mode';
  static const _keyOnboarding = 'onboarding_completed';
  static const _keyDisplayName = 'display_name';
  static const _keyFavourites = 'favourite_service_ids';
  static const _keyRecentlyViewed = 'recently_viewed_service_ids';
  static const maxRecentlyViewed = 20;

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

  /// Private, device-local user records. Catalogues are read-only reference
  /// data; these IDs are migrated to the local SQLite/Drift user tables later.
  List<String> get favouriteServiceIds =>
      List.unmodifiable(_prefs.getStringList(_keyFavourites) ?? const <String>[]);
  Future<void> setFavouriteServiceIds(List<String> ids) =>
      _prefs.setStringList(_keyFavourites, ids);

  List<String> get recentlyViewedServiceIds => List.unmodifiable(
      _prefs.getStringList(_keyRecentlyViewed) ?? const <String>[]);
  Future<void> setRecentlyViewedServiceIds(List<String> ids) =>
      _prefs.setStringList(_keyRecentlyViewed,
          ids.take(maxRecentlyViewed).toList(growable: false));
}
