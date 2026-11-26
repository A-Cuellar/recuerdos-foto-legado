import 'package:flutter/material.dart';

class AppTheme {
  static const Color seedColor = Color(0xFFD4B878);
  static const Color backgroundBlack = Color(0xFF121212);
  static const Color fieldGrey = Color(0xFF2E2E2E);

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
      surface: backgroundBlack,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: backgroundBlack,
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundBlack,
        foregroundColor: seedColor,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fieldGrey,
        hintStyle: TextStyle(color: Colors.grey[500]),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: fieldGrey,
        labelStyle: TextStyle(color: Colors.white),
        side: BorderSide(color: seedColor),
        shape: StadiumBorder(),
      ),
    );
  }
}
