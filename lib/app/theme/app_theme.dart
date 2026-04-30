import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static const Color accent = Color(0xFF2EC4B6);
  static const Color ink = Color(0xFF050505);
  static const Color mutedText = Color(0xFF4B5563);
  static const Color border = Color(0xFFD7DADE);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: Colors.white,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.light,
      ),
      fontFamily: 'Roboto',
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: ink,
          fontSize: 68,
          fontWeight: FontWeight.w800,
          letterSpacing: 0,
          height: 0.95,
        ),
        titleMedium: TextStyle(
          color: ink,
          fontSize: 28,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          height: 1.2,
        ),
        labelLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: 0,
          height: 1.2,
        ),
        bodyLarge: TextStyle(
          color: mutedText,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
        ),
      ),
    );
  }
}
