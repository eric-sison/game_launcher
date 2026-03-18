// lib/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  // ── Color palette ────────────────────────────────────────────────
  static const Color background    = Color(0xFF0A0A0F);
  static const Color surface       = Color(0xFF13131A);
  static const Color surfaceHigh   = Color(0xFF1E1E2A);
  static const Color border        = Color(0xFF2A2A3A);
  static const Color accent        = Color(0xFF00E5FF);   // cyan neon
  static const Color accentWarm    = Color(0xFFFF6B35);   // orange neon
  static const Color textPrimary   = Color(0xFFF0F0FF);
  static const Color textSecondary = Color(0xFF7A7A9A);
  static const Color textDim       = Color(0xFF3A3A5A);
  static const Color highlight     = Color(0xFF252535);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: accent,
        secondary: accentWarm,
        surface: surface,
        background: background,
        onPrimary: Colors.black,
        onSurface: textPrimary,
      ),

      // ── Text theme ──────────────────────────────────────────────
      fontFamily: 'Rajdhani',   // Install via google_fonts if needed
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: textPrimary,
          fontSize: 32,
          fontWeight: FontWeight.w700,
          letterSpacing: 2,
        ),
        titleLarge: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          letterSpacing: 1,
        ),
        bodyMedium: TextStyle(
          color: textSecondary,
          fontSize: 14,
          letterSpacing: 0.5,
        ),
        labelSmall: TextStyle(
          color: textDim,
          fontSize: 11,
          letterSpacing: 1.5,
          fontWeight: FontWeight.w500,
        ),
      ),

      // ── App bar ─────────────────────────────────────────────────
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: textPrimary,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: background,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
      ),

      // ── Cards ───────────────────────────────────────────────────
      cardTheme: CardTheme(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: border, width: 1),
        ),
      ),

      // ── Dividers ────────────────────────────────────────────────
      dividerColor: border,
    );
  }

  // ── Glow box shadow ─────────────────────────────────────────────
  static List<BoxShadow> glowShadow(Color color, {double spread = 8}) => [
        BoxShadow(
          color: color.withOpacity(0.4),
          blurRadius: spread * 2,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: color.withOpacity(0.15),
          blurRadius: spread * 5,
          spreadRadius: 2,
        ),
      ];
}
