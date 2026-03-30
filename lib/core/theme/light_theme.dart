import 'package:flutter/material.dart';
import 'light_colors.dart';

ThemeData lightThemeData() {
  return ThemeData(
    brightness: Brightness.light,
    primaryColor: LightColors.primary,
    scaffoldBackgroundColor: LightColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: LightColors.primary,
      foregroundColor: LightColors.background,
      elevation: 0,
    ),
    colorScheme: const ColorScheme.light(
      primary: LightColors.primary,
      secondary: LightColors.secondary,
      error: LightColors.error,
      surface: LightColors.surface,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: LightColors.textPrimary, fontSize: 32, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: LightColors.textPrimary, fontSize: 16),
      bodyMedium: TextStyle(color: LightColors.textSecondary, fontSize: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: LightColors.primary,
        foregroundColor: LightColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: LightColors.primary),
      ),
    ),
  );
}
