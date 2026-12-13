import 'package:evently_project/core/constant/app_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../service/shared_preferences_service.dart';

class AppProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  String langCode = "en";
  final _prefs = SharedPreferencesService.instance;
  AppProvider() {
    final savedLanguage = _prefs.get(AppKeys.language);
    if (savedLanguage == 'en' || savedLanguage == 'ar') {
      langCode = savedLanguage;
    }

    final savedThemeIndex = _prefs.get(AppKeys.themeMode);
    if (savedThemeIndex is int) {
      themeMode = ThemeMode.values[savedThemeIndex];
    }
  }

  Future<bool> changeTheme(ThemeMode mode) async {
    final saved = await _prefs.set(key: AppKeys.themeMode, value: mode.index);
    if (!saved) return false;

    themeMode = mode;
    notifyListeners();
    return true;
  }

  Future<bool> changeLanguage(String lang) async {
    final saved = await _prefs.set(key: AppKeys.language, value: lang);
    if (!saved) return false;

    langCode = lang;
    notifyListeners();
    return true;
  }
}
