import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/app_constants.dart';

class AppConfigProvider extends ChangeNotifier {
  final SharedPreferences prefs;
  late ThemeMode themeMode;
  late String language;

  AppConfigProvider(this.prefs) {
    final savedIsDark = prefs.getBool(AppConstants.themeKey) ?? true;
    themeMode = savedIsDark ? ThemeMode.dark : ThemeMode.light;
    language =
        prefs.getString(AppConstants.languageKey) ?? AppConstants.english;
  }

  bool get isDark => themeMode == ThemeMode.dark;

  void changeTheme(ThemeMode newMode) {
    themeMode = newMode;
    prefs.setBool(AppConstants.themeKey, isDark);
    notifyListeners();
  }

  void changeLanguage(String newLanguage) {
    language = newLanguage;
    prefs.setString(AppConstants.languageKey, newLanguage);
    notifyListeners();
  }
}