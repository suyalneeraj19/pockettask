import 'package:flutter/material.dart';

class AppThemes {
  // "Cherry Blossom" Light Theme
  static final ThemeData cherryBlossomTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFFE98595),
    scaffoldBackgroundColor: const Color(0xFFFFF5F5),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFFE98595), // Soft Pink/Magenta for buttons and highlights
      secondary: Color(0xFF86B879), // Gentle Green for the checkmark icon
      surface: Color(0xFFFFFFFF), // White background for text fields
      background: Color(0xFFFFF5F5), // Light pinkish page background
      onPrimary: Colors.white, // Text on primary color buttons
      onSecondary: Colors.white, // Checkmark color
      onSurface: Color(0xFF333333), // Main text color
      onBackground: Color(0xFF333333), // Main text color
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFFF5F5),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFF333333)),
      titleTextStyle: TextStyle(color: Color(0xFF333333), fontSize: 22, fontWeight: FontWeight.bold),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      hintStyle: TextStyle(color: Colors.grey.shade400),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE98595),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16),
        elevation: 1,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: const Color(0xFF333333),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    useMaterial3: true,
  );

  // "Batman" Dark Theme
  static final ThemeData batmanTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFFFFD700), // Vibrant Yellow
    scaffoldBackgroundColor: const Color(0xFF121212),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFFFFD700),
      secondary: Color(0xFFFFD700), // Yellow for the checkmark icon
      surface: Color(0xFF1E1E1E), // Dark grey for text fields
      background: Color(0xFF121212), // Pure black page background
      onPrimary: Color(0xFF121212), // Text on primary color buttons (black)
      onSecondary: Color(0xFF121212), // Checkmark color (black)
      onSurface: Color(0xFFE0E0E0), // Light grey main text color
      onBackground: Color(0xFFE0E0E0), // Light grey main text color
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF121212),
      elevation: 0,
      iconTheme: IconThemeData(color: Color(0xFFE0E0E0)),
      titleTextStyle: TextStyle(color: Color(0xFFE0E0E0), fontSize: 22, fontWeight: FontWeight.bold),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1E1E1E),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      hintStyle: TextStyle(color: Colors.grey.shade600),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1E1E1E), // Dark grey button
        foregroundColor: const Color(0xFFE0E0E0), // Light grey text
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16),
        elevation: 1,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: const Color(0xFFE0E0E0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    useMaterial3: true,
  );
}
