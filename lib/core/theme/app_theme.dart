import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF09090B),
      colorScheme: const ColorScheme.dark(
        surface: Color(0xFF09090B), 
        primary: Color(0xFF00F0FF), // Neon Cyan
        secondary: Color(0xFF00FF41), // Matrix Green
      ),
      cardTheme: const CardThemeData( // Fixed: Changed from CardTheme to CardThemeData
        color: Color(0xFF18181B),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF09090B),
        elevation: 0,
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFFFFFFF),
      colorScheme: const ColorScheme.light(
        surface: Color(0xFFF4F4F5),
        primary: Color(0xFF2563EB), 
        secondary: Color(0xFF16A34A),
      ),
      cardTheme: const CardThemeData( // Fixed: Changed from CardTheme to CardThemeData
        color: Color(0xFFFFFFFF),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }
}