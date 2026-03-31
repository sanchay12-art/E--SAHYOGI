import 'package:flutter/material.dart';

class AppPalette {
  static const Color saffron = Color(0xFFFF8C42);
  static const Color navy = Color(0xFF0B2B5B);
  static const Color green = Color(0xFF2E8B57);
  static const Color canvas = Color(0xFFF4F7FB);
  static const Color textStrong = Color(0xFF132238);
  static const Color textMuted = Color(0xFF5E6C82);
}

ThemeData buildAppTheme() {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: AppPalette.navy,
    brightness: Brightness.light,
  ).copyWith(
    primary: AppPalette.navy,
    secondary: AppPalette.saffron,
    surface: Colors.white,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: AppPalette.canvas,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFD7DDE8)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFD7DDE8)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: AppPalette.navy, width: 1.4),
      ),
      labelStyle: const TextStyle(
        color: AppPalette.textMuted,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
