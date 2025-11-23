import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData darkGoldTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0D0D0D),

    colorScheme: const ColorScheme.dark(
      primary: Color(0xFFD4AF37),   // Doré
      secondary: Color(0xFF6B4F2A), // Brun
      surface: Color(0xFF1A1A1A),
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0D0D0D),
      elevation: 0,
      titleTextStyle: TextStyle(
        color: Color(0xFFD4AF37),
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: Color(0xFFD4AF37)),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF111111),
      selectedItemColor: Color(0xFFD4AF37),
      unselectedItemColor: Colors.white70,
      elevation: 12,
      type: BottomNavigationBarType.fixed,
    ),

    
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: Color(0xFFD4AF37),
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        color: Colors.white70,
        fontSize: 16,
      ),
    ),
  );
}
