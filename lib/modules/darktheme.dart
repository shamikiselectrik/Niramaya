import 'package:flutter/material.dart';

class ThemeSettings {
  static ThemeMode themeMode = ThemeMode.light;

  static final ValueNotifier<int> themeNotifier =
      ValueNotifier<int>(0);

  // Toggle between Light and Dark
  static void toggleTheme() {
    themeMode = themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;

    themeNotifier.value++;
  }

  // Set Light Theme
  static void setLightTheme() {
    themeMode = ThemeMode.light;
    themeNotifier.value++;
  }

  // Set Dark Theme
  static void setDarkTheme() {
    themeMode = ThemeMode.dark;
    themeNotifier.value++;
  }

  // Check current theme
  static bool get isDarkMode =>
      themeMode == ThemeMode.dark;
}