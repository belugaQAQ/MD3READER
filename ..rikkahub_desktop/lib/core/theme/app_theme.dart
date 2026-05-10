import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const String _fontFamily = 'Noto Sans SC, PingFang SC, Microsoft YaHei, SimHei, sans-serif';

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: _fontFamily,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6750A4),
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: false,
      elevation: 0,
    ),
    navigationRailTheme: const NavigationRailThemeData(
      labelType: NavigationRailLabelType.all,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      elevation: 2,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(28),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontFamily: _fontFamily),
      displayMedium: TextStyle(fontFamily: _fontFamily),
      displaySmall: TextStyle(fontFamily: _fontFamily),
      headlineLarge: TextStyle(fontFamily: _fontFamily),
      headlineMedium: TextStyle(fontFamily: _fontFamily),
      headlineSmall: TextStyle(fontFamily: _fontFamily),
      titleLarge: TextStyle(fontFamily: _fontFamily),
      titleMedium: TextStyle(fontFamily: _fontFamily),
      titleSmall: TextStyle(fontFamily: _fontFamily),
      bodyLarge: TextStyle(fontFamily: _fontFamily),
      bodyMedium: TextStyle(fontFamily: _fontFamily),
      bodySmall: TextStyle(fontFamily: _fontFamily),
      labelLarge: TextStyle(fontFamily: _fontFamily),
      labelMedium: TextStyle(fontFamily: _fontFamily),
      labelSmall: TextStyle(fontFamily: _fontFamily),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: _fontFamily,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6750A4),
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: false,
      elevation: 0,
    ),
    navigationRailTheme: const NavigationRailThemeData(
      labelType: NavigationRailLabelType.all,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      elevation: 2,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(28),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontFamily: _fontFamily),
      displayMedium: TextStyle(fontFamily: _fontFamily),
      displaySmall: TextStyle(fontFamily: _fontFamily),
      headlineLarge: TextStyle(fontFamily: _fontFamily),
      headlineMedium: TextStyle(fontFamily: _fontFamily),
      headlineSmall: TextStyle(fontFamily: _fontFamily),
      titleLarge: TextStyle(fontFamily: _fontFamily),
      titleMedium: TextStyle(fontFamily: _fontFamily),
      titleSmall: TextStyle(fontFamily: _fontFamily),
      bodyLarge: TextStyle(fontFamily: _fontFamily),
      bodyMedium: TextStyle(fontFamily: _fontFamily),
      bodySmall: TextStyle(fontFamily: _fontFamily),
      labelLarge: TextStyle(fontFamily: _fontFamily),
      labelMedium: TextStyle(fontFamily: _fontFamily),
      labelSmall: TextStyle(fontFamily: _fontFamily),
    ),
  );
}