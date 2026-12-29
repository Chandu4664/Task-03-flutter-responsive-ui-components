import 'package:flutter/material.dart';

/// Global design tokens for colors, spacing, radii, and typography.
class AppTokens {
  AppTokens._();

  // Spacing scale
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;

  // Corner radii
  static const double radiusSm = 10;
  static const double radiusMd = 16;
  static const double radiusLg = 24;
  static const double radiusPill = 999;

  // Brand palette
  static const Color primary = Color(0xFF4F46E5);      // Indigo 600
  static const Color primaryDark = Color(0xFF818CF8);  // Indigo 400
  static const Color secondary = Color(0xFF0EA5E9);    // Sky 500
  static const Color accent = Color(0xFFF59E0B);       // Amber 500
}

class AppTheme {
  AppTheme._();

  static TextTheme _buildTextTheme(Color onSurface, Color muted) => TextTheme(
        displaySmall: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -0.6, color: onSurface),
        headlineSmall: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: -0.3, color: onSurface),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: onSurface),
        bodyMedium: TextStyle(fontSize: 14, height: 1.45, color: onSurface),
        bodySmall: TextStyle(fontSize: 12, height: 1.35, color: muted),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: onSurface),
      );

  static ThemeData light() {
    const surface = Color(0xFFFFFFFF);
    const background = Color(0xFFF5F7FB);
    const onSurface = Color(0xFF0F172A);
    const muted = Color(0xFF64748B);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.light(
        primary: AppTokens.primary,
        secondary: AppTokens.secondary,
        surface: surface,
        onSurface: onSurface,
        surfaceContainerHighest: Color(0xFFE8EDF5),
      ),
      textTheme: _buildTextTheme(onSurface, muted),
      cardTheme: CardTheme(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          side: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }

  static ThemeData dark() {
    const surface = Color(0xFF151C2C);
    const background = Color(0xFF0B1120);
    const onSurface = Color(0xFFF8FAFC);
    const muted = Color(0xFF94A3B8);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: AppTokens.primaryDark,
        secondary: AppTokens.secondary,
        surface: surface,
        onSurface: onSurface,
        surfaceContainerHighest: Color(0xFF1E293B),
      ),
      textTheme: _buildTextTheme(onSurface, muted),
      cardTheme: CardTheme(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          side: const BorderSide(color: Color(0xFF243045)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}
