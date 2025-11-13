import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String keyThemeMode = 'themeMode';
  static const String keyLocaleCode = 'localeCode';
  static const String keyIsLoggedIn = 'isLoggedIn';

  final SharedPreferences prefs;

  PreferencesService(this.prefs);

  // Theme
  String? getThemeMode() => prefs.getString(keyThemeMode);
  Future<void> setThemeMode(String value) => prefs.setString(keyThemeMode, value);

  // Locale
  String? getLocaleCode() => prefs.getString(keyLocaleCode);
  Future<void> setLocaleCode(String value) => prefs.setString(keyLocaleCode, value);

  // Login
  bool getIsLoggedIn() => prefs.getBool(keyIsLoggedIn) ?? false;
  Future<void> setIsLoggedIn(bool value) => prefs.setBool(keyIsLoggedIn, value);
}
