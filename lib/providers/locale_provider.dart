import 'package:flutter/material.dart';
import '../services/preferences_service.dart';

class LocaleProvider extends ChangeNotifier {
  final PreferencesService _prefs;
  Locale _locale;

  LocaleProvider(this._prefs, this._locale);

  Locale get locale => _locale;

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    await _prefs.setLocaleCode(locale.languageCode);
    notifyListeners();
  }
}
