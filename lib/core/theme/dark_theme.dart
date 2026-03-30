import 'package:flutter/material.dart';
import 'dark_colors.dart';

ThemeData darkThemeData() {
  return ThemeData(
    brightness: Brightness.dark,
    primaryColor: DarkColors.primary,
    scaffoldBackgroundColor: DarkColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: DarkColors.surface,
      foregroundColor: DarkColors.textPrimary,
      elevation: 0,
    ),
    colorScheme: const ColorScheme.dark(
      primary: DarkColors.primary,
      secondary: DarkColors.secondary,
      error: DarkColors.error,
      surface: DarkColors.surface,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: DarkColors.textPrimary, fontSize: 32, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: DarkColors.textPrimary, fontSize: 16),
      bodyMedium: TextStyle(color: DarkColors.textSecondary, fontSize: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: DarkColors.primary,
        foregroundColor: DarkColors.textPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: DarkColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.white24),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: DarkColors.primary),
      ),
    ),
  );
}
