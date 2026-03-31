import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class LaundryColors {
  static const background = Color(0xFF090B08);
  static const backgroundTop = Color(0xFF14180E);
  static const mist = Color(0xFF121611);
  static const frost = Color(0xFF171C14);
  static const line = Color(0x1FFFFFFF);
  static const ink = Color(0xFFF5F6EF);
  static const slate = Color(0xFF949B8C);
  static const shadow = Color(0x99000000);
  static const accent = Color(0xFFD9F45B);
  static const accentSoft = Color(0xFF8FAE20);
  static const success = Color(0xFF65D38C);
  static const warning = Color(0xFFFFC857);
  static const pearl = Color(0xFFF7F9F1);
  static const graphite = Color(0xFF10130F);
  static const surface = Color(0xFF121611);
  static const surfaceRaised = Color(0xFF181D16);
  static const surfaceBright = Color(0xFF1D2419);
  static const divider = Color(0x24FFFFFF);
  static const danger = Color(0xFFFF7B68);
}

abstract final class AppTheme {
  static ThemeData dark() {
    final scheme = const ColorScheme.dark().copyWith(
      primary: LaundryColors.accent,
      onPrimary: LaundryColors.graphite,
      secondary: LaundryColors.accent,
      onSecondary: LaundryColors.graphite,
      surface: LaundryColors.surface,
      onSurface: LaundryColors.ink,
      error: LaundryColors.danger,
      onError: LaundryColors.graphite,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      brightness: Brightness.dark,
    );

    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displayLarge: GoogleFonts.spaceGrotesk(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        height: 0.98,
        color: LaundryColors.ink,
      ),
      displayMedium: GoogleFonts.spaceGrotesk(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1,
        color: LaundryColors.ink,
      ),
      headlineLarge: GoogleFonts.spaceGrotesk(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.02,
        color: LaundryColors.ink,
      ),
      headlineMedium: GoogleFonts.spaceGrotesk(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.08,
        color: LaundryColors.ink,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: LaundryColors.ink,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: LaundryColors.ink,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 15,
        height: 1.45,
        fontWeight: FontWeight.w500,
        color: LaundryColors.pearl,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 13,
        height: 1.4,
        fontWeight: FontWeight.w500,
        color: LaundryColors.slate,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 13,
        letterSpacing: -0.1,
        fontWeight: FontWeight.w700,
        color: LaundryColors.ink,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: LaundryColors.slate,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color: LaundryColors.slate,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: LaundryColors.background,
      textTheme: textTheme,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      canvasColor: LaundryColors.background,
      dividerColor: LaundryColors.divider,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: LaundryColors.ink,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      iconTheme: const IconThemeData(color: LaundryColors.ink),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.04),
        hintStyle: textTheme.bodyMedium,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(26),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(26),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(26),
          borderSide: const BorderSide(color: LaundryColors.accent),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: LaundryColors.accent,
          foregroundColor: LaundryColors.graphite,
          minimumSize: const Size(0, 58),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          textStyle: textTheme.labelLarge?.copyWith(
            color: LaundryColors.graphite,
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: LaundryColors.ink,
          minimumSize: const Size(0, 54),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: Colors.white.withValues(alpha: 0.04),
        selectedColor: LaundryColors.accent.withValues(alpha: 0.14),
        labelStyle: textTheme.labelMedium,
        side: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  static ThemeData light() => dark();
}
