import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Private constructor
  AppTheme._();

  // --- App Colors ---
  static const Color _lightPrimaryColor = Color(0xFF160440); // A dark space blue
  static const Color _lightOnPrimaryColor = Colors.white;
  static const Color _lightBackgroundColor = Color(0xFFFAFAFA); // Very light grey
  static const Color _lightSurfaceColor = Colors.white;
  static const Color _lightTextColor = Colors.black87;

  static const Color _darkPrimaryColor = Color(0xFFB2DFDB); // A light teal
  static const Color _darkOnPrimaryColor = Colors.black;
  static const Color _darkBackgroundColor = Color(0xFF121212); // Standard dark
  static const Color _darkSurfaceColor = Color(0xFF1E1E1E); // Slightly lighter dark
  static const Color _darkTextColor = Colors.white70;

  static const Color _accentColor = Color(0xFF08C952); // Portal green

  // --- Text Theme ---
  static final TextTheme _textTheme = TextTheme(
    displayLarge: GoogleFonts.roboto(
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
    bodyLarge: GoogleFonts.roboto(
      fontSize: 16,
      fontWeight: FontWeight.normal,
    ),
    labelLarge: GoogleFonts.roboto(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    titleMedium: GoogleFonts.roboto(
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  );

  // --- Light Theme ---
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: _lightBackgroundColor,
    primaryColor: _lightPrimaryColor,
    textTheme: _textTheme.apply(bodyColor: _lightTextColor, displayColor: _lightTextColor),
    colorScheme: const ColorScheme.light(
      primary: _lightPrimaryColor,
      onPrimary: _lightOnPrimaryColor,
      secondary: _accentColor,
      onSecondary: Colors.black,
      surface: _lightBackgroundColor,
      onSurface: _lightTextColor,
      error: Colors.redAccent,
      onError: Colors.white,
    ),

    // --- Component Themes (Light) ---
    appBarTheme: const AppBarTheme(
      backgroundColor: _lightPrimaryColor,
      foregroundColor: _lightOnPrimaryColor, // Icon/text color
      elevation: 0,
      centerTitle: true,
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: _accentColor,
      foregroundColor: Colors.black,
    ),
    
    cardTheme: CardThemeData(
      elevation: 2,
      shadowColor: Colors.black26,
      color: _lightSurfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );

  // --- Dark Theme ---
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: _darkBackgroundColor,
    primaryColor: _darkPrimaryColor,
    textTheme: _textTheme.apply(bodyColor: _darkTextColor, displayColor: _darkTextColor),
    colorScheme: const ColorScheme.dark(
      primary: _darkPrimaryColor,
      onPrimary: _darkOnPrimaryColor,
      secondary: _accentColor,
      onSecondary: Colors.black,
      background: _darkBackgroundColor,
      onBackground: _darkTextColor,
      surface: _darkSurfaceColor,
      onSurface: _darkTextColor,
      error: Colors.red,
      onError: Colors.black,
    ),

    // --- Component Themes (Dark) ---
    appBarTheme: const AppBarTheme(
      color: _darkSurfaceColor, // Darker app bar
      foregroundColor: _darkTextColor, // Icon/text color
      elevation: 0,
      centerTitle: true,
    ),
    
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: _accentColor,
      foregroundColor: Colors.black,
    ),

    cardTheme: CardThemeData(
      elevation: 0,
      color: _darkSurfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}