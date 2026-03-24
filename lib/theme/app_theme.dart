import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData dark() {
    const bg = Color(0xFF070B14);
    const panel = Color(0xFF0D1526);
    const text = Color(0xFFE8EEFC);
    const accent = Color(0xFF2D5BFF);
    const accentSoft = Color(0xFF7AA2FF);

    final scheme = ColorScheme.fromSeed(
      seedColor: accentSoft,
      brightness: Brightness.dark,
    );

    OutlineInputBorder _border(Color c) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: c, width: 1),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,

      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xEE070B14),
        foregroundColor: text,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: text,
          fontSize: 18,
          fontWeight: FontWeight.w900,
        ),
      ),

      cardTheme: CardThemeData(
        color: panel,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0x1FFFFFFF)),
        ),
      ),

      textTheme: const TextTheme(
        titleLarge: TextStyle(color: text, fontWeight: FontWeight.w900),
        titleMedium: TextStyle(color: text, fontWeight: FontWeight.w900),
        bodyLarge: TextStyle(color: text),
        bodyMedium: TextStyle(color: text),
        labelLarge: TextStyle(color: text, fontWeight: FontWeight.w800),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0x14FFFFFF),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        labelStyle: const TextStyle(color: Color(0xB3E8EEFC), fontWeight: FontWeight.w700),
        hintStyle: const TextStyle(color: Color(0x80E8EEFC)),
        border: _border(const Color(0x24FFFFFF)),
        enabledBorder: _border(const Color(0x24FFFFFF)),
        focusedBorder: _border(const Color(0x807AA2FF)),
        errorBorder: _border(const Color(0x80FF5F5F)),
        focusedErrorBorder: _border(const Color(0xB0FF5F5F)),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w900),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: text,
          side: const BorderSide(color: Color(0x24FFFFFF)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accentSoft,
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}