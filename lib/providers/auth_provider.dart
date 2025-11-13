import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/mock_api_service.dart';
import '../services/preferences_service.dart';

class AuthProvider extends ChangeNotifier {
  final MockApiService _api;
  final PreferencesService _prefs;

  UserModel? _currentUser;

  AuthProvider(this._api, this._prefs);

  UserModel? get currentUser => _currentUser;

  bool get isLoggedIn => _prefs.getIsLoggedIn();

  Future<bool> login(String email, String password) async {
    try {
      final user = await _api.login(email, password);
      _currentUser = user;
      await _prefs.setIsLoggedIn(true);
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    try {
      final user = await _api.register(name, email, password);
      _currentUser = user;
      await _prefs.setIsLoggedIn(true);
      notifyListeners();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    await _prefs.setIsLoggedIn(false);
    notifyListeners();
  }
}
