import 'package:flutter/material.dart';

class AppTheme {
  static const Color pinkSoft = Color(0xFFFFE4E1); // Misty Rose
  static const Color pinkMain = Color(0xFFFFB6C1); // Light Pink
  static const Color pinkAccent = Color(0xFFFF69B4); // Hot Pink
  static const Color purpleLight = Color(0xFFF3E5F5); // Lavender
  static const Color textDark = Color(0xFF4A4444); // Dark Greyish

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: pinkMain,
        primary: pinkMain,
        secondary: pinkAccent,
        surface: pinkSoft,
      ),
      scaffoldBackgroundColor: pinkSoft,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: pinkAccent,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          fontFamily:
              'Pacifico', // We'll use a standard font if Pacifico is not available
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: pinkAccent,
        foregroundColor: Colors.white,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
