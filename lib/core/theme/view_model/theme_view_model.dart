import 'package:flutter/material.dart';
import 'package:legalfiling/core/services/session_manager.dart';

class ThemeViewModel extends ChangeNotifier {
  bool isDarkMode = false;

  ThemeViewModel() {
    loadTheme();
  }

  void loadTheme() {
    isDarkMode = MySharedPreferences.getTheme();
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    isDarkMode = !isDarkMode;

    await MySharedPreferences.setTheme(isDarkMode);

    notifyListeners();
  }
}