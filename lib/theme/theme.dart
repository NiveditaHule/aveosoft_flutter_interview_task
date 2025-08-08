import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF004481), // Deep bank blue
    scaffoldBackgroundColor: const Color(0xFFF5F6FA), // Soft background

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF004481),
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),

    cardTheme: CardTheme(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
      titleMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black87),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF004481),
      foregroundColor: Colors.white,
    ),

    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: const Color(0xFF004481),
      secondary: const Color(0xFF00A86B), // Fresh green for credits
      error: const Color(0xFFD32F2F), // Strong red for debits
    ),
  );
}
