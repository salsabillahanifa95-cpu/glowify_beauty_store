import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  /// 🎨 MAIN COLOR
  static const primary = Color(0xFFE91E63);

  /// ☀️ LIGHT THEME
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    brightness: Brightness.light,

    scaffoldBackgroundColor: const Color(0xFFFDF6F9),

    primaryColor: primary,

    colorScheme: ColorScheme.fromSeed(seedColor: primary),

    /// 🔥 FONT
    textTheme: GoogleFonts.poppinsTextTheme(),

    /// 🔥 APPBAR
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,

      elevation: 0,

      centerTitle: true,

      foregroundColor: Colors.black,
    ),

    /// 🔥 INPUT
    inputDecorationTheme: InputDecorationTheme(
      filled: true,

      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),

        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),

        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),

        borderSide: const BorderSide(color: primary, width: 2),
      ),
    ),

    /// 🔥 BUTTON
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,

        foregroundColor: Colors.white,

        minimumSize: const Size(double.infinity, 52),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

        textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    ),

    /// 🔥 CARD
    /// 🔥 CARD
    cardTheme: CardThemeData(
      color: Colors.white,

      elevation: 2,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  );

  /// 🌙 DARK THEME
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    brightness: Brightness.dark,

    scaffoldBackgroundColor: const Color(0xFF121212),

    primaryColor: primary,

    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,

      brightness: Brightness.dark,
    ),

    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),

    /// 🔥 APPBAR
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E1E1E),

      elevation: 0,

      centerTitle: true,

      foregroundColor: Colors.white,
    ),

    /// 🔥 CARD
    cardTheme: CardThemeData(
      color: const Color(0xFF1E1E1E),

      elevation: 2,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    /// 🔥 INPUT
    inputDecorationTheme: InputDecorationTheme(
      filled: true,

      fillColor: const Color(0xFF1E1E1E),

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),

        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),

        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),

        borderSide: const BorderSide(color: primary, width: 2),
      ),
    ),
  );
}
