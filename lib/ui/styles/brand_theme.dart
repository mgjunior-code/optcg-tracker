import 'package:flutter/material.dart';

class BrandTheme {
  // Paleta base (mais escura e suave)
  static const Color primaryRed     = Color(0xFFB71C1C); // Red 900
  static const Color accentYellow   = Color(0xFFF9A825); // Yellow 800
  static const Color backgroundDark = Color(0xFF0D0D0D);
  static const Color surfaceDark    = Color(0xFF121212);
  static const Color cardDark       = Color(0xFF1A1A1A);

  static ThemeData dark() {
    final cs = const ColorScheme.dark().copyWith(
      primary: primaryRed,
      onPrimary: Colors.white,
      secondary: accentYellow,
      onSecondary: Colors.black,
      surface: surfaceDark,
      onSurface: Colors.white,
      background: backgroundDark,
      onBackground: Colors.white,
      error: Colors.redAccent,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: cs,
      scaffoldBackgroundColor: cs.background,
      appBarTheme: AppBarTheme(
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: cardDark,
        elevation: 1,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: cs.onSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: cs.primary,
          foregroundColor: cs.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cs.secondary,
        foregroundColor: cs.onSecondary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardDark,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerColor: const Color(0xFF2A2A2A),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cardDark,
        contentTextStyle: const TextStyle(color: Colors.white),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
