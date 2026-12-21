// app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Central color palette + theme for DayOut.
///
/// Inspired by Yelp's confident red-on-white identity, broadened with a
/// cool blue accent, and finished with a light touch of "Fruitiger Aero" —
/// the glossy, sky-and-water, translucent-highlight look popular in
/// late-2000s UI design (think glassy buttons with a soft light streak
/// across the top). Surfaces stay mostly white/light; red and blue are
/// saved for things that should command attention (app bar, primary
/// actions, accents) rather than smeared across every surface.
class AppColors {
  AppColors._();

  // Reds (Yelp-inspired)
  static const Color red = Color(0xFFD32323);
  static const Color redDark = Color(0xFFA31515);
  static const Color redLight = Color(0xFFFF6B57);
  static const Color redTint = Color(0xFFFFF0EE);

  // Blues (Fruitiger Aero sky/water)
  static const Color blue = Color(0xFF1E88E5);
  static const Color blueDark = Color(0xFF0D47A1);
  static const Color blueLight = Color(0xFF6EC6FF);
  static const Color blueTint = Color(0xFFEAF6FF);

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF7FAFC);
  static const Color ink = Color(0xFF223142);
  static const Color inkSoft = Color(0xFF5C6B7A);
  static const Color divider = Color(0xFFE1E8ED);

  // Gradients — the glossy Fruitiger Aero touch, used sparingly.
  static const LinearGradient appBarGradient = LinearGradient(
    colors: [blueDark, blue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryButtonGradient = LinearGradient(
    colors: [redLight, red],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient blueAccentGradient = LinearGradient(
    colors: [blue, blueDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  /// A soft white streak that fades out — the "glass highlight" that
  /// gives buttons/cards/frames a glossy, rounded-plastic feel.
  static const LinearGradient glossHighlight = LinearGradient(
    colors: [Color(0x77FFFFFF), Color(0x00FFFFFF)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.65],
  );
}

ThemeData buildAppTheme() {
  final base = ThemeData(useMaterial3: true);
  
  // Set up foundational font text themes
  final openSansTextTheme = GoogleFonts.openSansTextTheme(base.textTheme);

  return base.copyWith(
    scaffoldBackgroundColor: AppColors.offWhite,
    colorScheme: base.colorScheme.copyWith(
      primary: AppColors.red,
      secondary: AppColors.blue,
      surface: AppColors.white,
      error: AppColors.redDark,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.blueDark,
      foregroundColor: AppColors.white,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.fredoka(
        color: AppColors.white,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    ),
    // Base body text uses Open Sans. 
    // Headings and Display fonts are overridden with Fredoka.
    textTheme: openSansTextTheme.apply(
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    ).copyWith(
      displayLarge: GoogleFonts.fredoka(textStyle: openSansTextTheme.displayLarge),
      displayMedium: GoogleFonts.fredoka(textStyle: openSansTextTheme.displayMedium),
      displaySmall: GoogleFonts.fredoka(textStyle: openSansTextTheme.displaySmall),
      headlineLarge: GoogleFonts.fredoka(textStyle: openSansTextTheme.headlineLarge),
      headlineMedium: GoogleFonts.fredoka(textStyle: openSansTextTheme.headlineMedium),
      headlineSmall: GoogleFonts.fredoka(textStyle: openSansTextTheme.headlineSmall),
      titleLarge: GoogleFonts.fredoka(textStyle: openSansTextTheme.titleLarge),
      titleMedium: GoogleFonts.fredoka(textStyle: openSansTextTheme.titleMedium),
      titleSmall: GoogleFonts.fredoka(textStyle: openSansTextTheme.titleSmall),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.red;
        return AppColors.white;
      }),
      checkColor: const WidgetStatePropertyAll(AppColors.white),
      side: const BorderSide(color: AppColors.inkSoft, width: 1.4),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.blue,
      inactiveTrackColor: AppColors.blueTint,
      thumbColor: AppColors.red,
      overlayColor: AppColors.red.withValues(alpha: 0.15),
      valueIndicatorColor: AppColors.blueDark,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: AppColors.white,
        elevation: 3,
        shadowColor: AppColors.red.withValues(alpha: 0.4),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        textStyle: GoogleFonts.fredoka(
          fontWeight: FontWeight.w500, 
          fontSize: 16,
          letterSpacing: 0.5,
        ),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.red,
      foregroundColor: AppColors.white,
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: AppColors.blueTint,
      labelStyle: GoogleFonts.openSans(color: AppColors.blueDark, fontSize: 12),
      side: BorderSide.none,
    ),
  );
}