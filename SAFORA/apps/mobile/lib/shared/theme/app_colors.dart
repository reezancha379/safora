/// SAFORA Emergency-Ready Color Palette
///
/// Based on design.md specifications:
/// - Deep navy/charcoal for stable surfaces
/// - Warm off-white backgrounds
/// - Red reserved for immediate emergency actions
/// - Amber for warnings and stale information
/// - Green/teal for confirmed safe/available states only

import 'package:flutter/material.dart';

/// SAFORA color palette with semantic naming for emergency contexts
class SaforaColors {
  // Private constructor to prevent instantiation
  SaforaColors._();

  // =========================================================================
  // SEMANTIC EMERGENCY COLORS
  // =========================================================================

  /// Emergency Red - SOS, critical actions, immediate danger
  /// Use ONLY for: SOS button, emergency actions, critical alerts
  static const Color emergencyRed = Color(0xFFDC2626); // Red 600
  static const Color emergencyRedLight = Color(0xFFEF4444); // Red 500
  static const Color emergencyRedDark = Color(0xFFB91C1C); // Red 700
  static const Color emergencyRedContainer = Color(0xFFFEF2F2); // Red 50
  static const Color emergencyRedOnContainer = Color(0xFF7F1D1D); // Red 900

  /// Warning Amber - cautions, stale data, pending states
  /// Use for: offline warnings, stale content, sync pending
  static const Color warningAmber = Color(0xFFD97706); // Amber 600
  static const Color warningAmberLight = Color(0xFFF59E0B); // Amber 500
  static const Color warningAmberDark = Color(0xFFB45309); // Amber 700
  static const Color warningAmberContainer = Color(0xFFFFF8E1); // Amber 50
  static const Color warningAmberOnContainer = Color(0xFF78350F); // Amber 900

  /// Safe Green/Teal - confirmed safe, available, acknowledged
  /// Use sparingly: ONLY for confirmed states, NOT general decoration
  static const Color safeTeal = Color(0xFF0D9488); // Teal 600
  static const Color safeTealLight = Color(0xFF14B8A6); // Teal 500
  static const Color safeTealDark = Color(0xFF0F766E); // Teal 700
  static const Color safeTealContainer = Color(0xFFF0FDFA); // Teal 50
  static const Color safeTealOnContainer = Color(0xFF134E4A); // Teal 900

  // =========================================================================
  // NEUTRAL SURFACES (Deep Navy/Charcoal + Warm Off-White)
  // =========================================================================

  /// Primary surface - deep navy/charcoal for stable backgrounds
  static const Color surfacePrimary = Color(0xFF0F172A); // Slate 950
  static const Color surfacePrimaryVariant = Color(0xFF1E293B); // Slate 800
  static const Color surfacePrimaryContainer = Color(0xFF334155); // Slate 700

  /// Secondary surface - warm off-white for content areas
  static const Color surfaceSecondary = Color(0xFFF8FAFC); // Slate 50
  static const Color surfaceSecondaryVariant = Color(0xFFF1F5F9); // Slate 100
  static const Color surfaceSecondaryContainer = Color(0xFFE2E8F0); // Slate 200

  /// Tertiary surface - subtle separation
  static const Color surfaceTertiary = Color(0xFFFFFFFF); // White
  static const Color surfaceTertiaryVariant = Color(0xFFF8FAFC); // Slate 50

  // =========================================================================
  // TEXT & CONTENT COLORS
  // =========================================================================

  /// Primary text on dark surfaces
  static const Color onSurfacePrimary = Color(0xFFF8FAFC); // Slate 50
  static const Color onSurfacePrimaryVariant = Color(0xFFE2E8F0); // Slate 200
  static const Color onSurfacePrimaryMuted = Color(0xFF94A3B8); // Slate 400

  /// Primary text on light surfaces
  static const Color onSurfaceSecondary = Color(0xFF0F172A); // Slate 950
  static const Color onSurfaceSecondaryVariant = Color(0xFF334155); // Slate 700
  static const Color onSurfaceSecondaryMuted = Color(0xFF64748B); // Slate 500

  // =========================================================================
  // BORDER & DIVIDER COLORS
  // =========================================================================

  static const Color borderPrimary = Color(0xFF334155); // Slate 700
  static const Color borderSecondary = Color(0xFFE2E8F0); // Slate 200
  static const Color borderFocus = Color(0xFF3B82F6); // Blue 500

  // =========================================================================
  // STATE OVERLAYS
  // =========================================================================

  static const Color overlayPressed = Color(0x1A000000); // 10% black
  static const Color overlayHover = Color(0x0D000000); // 5% black
  static const Color overlayFocus = Color(0x1F3B82F6); // 12% blue
  static const Color overlayDisabled = Color(0x1A000000); // 10% black

  // =========================================================================
  // SHADOW COLORS
  // =========================================================================

  static const Color shadowColor = Color(0xFF000000);
  static const Color shadowColorLight = Color(0x33000000); // 20% opacity

  // =========================================================================
  // SEMANTIC COLOR MAPS FOR THEME DATA
  // =========================================================================

  /// Light color scheme (warm off-white backgrounds)
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: surfacePrimary, // Navy for primary actions on light
    onPrimary: onSurfacePrimary,
    primaryContainer: surfacePrimaryContainer,
    onPrimaryContainer: onSurfacePrimary,
    secondary: surfacePrimaryVariant,
    onSecondary: onSurfacePrimary,
    secondaryContainer: surfaceSecondaryVariant,
    onSecondaryContainer: onSurfaceSecondary,
    tertiary: safeTeal,
    onTertiary: Colors.white,
    tertiaryContainer: safeTealContainer,
    onTertiaryContainer: safeTealOnContainer,
    error: emergencyRed,
    onError: Colors.white,
    errorContainer: emergencyRedContainer,
    onErrorContainer: emergencyRedOnContainer,
    surface: surfaceSecondary,
    onSurface: onSurfaceSecondary,
    surfaceContainerHighest: surfaceSecondaryVariant,
    surfaceContainerHigh: surfaceSecondaryContainer,
    surfaceContainer: surfaceTertiary,
    surfaceContainerLow: surfaceTertiaryVariant,
    surfaceContainerLowest: Colors.white,
    onSurfaceVariant: onSurfaceSecondaryVariant,
    outline: borderSecondary,
    outlineVariant: borderSecondary,
    shadow: shadowColorLight,
    scrim: shadowColorLight,
    inverseSurface: surfacePrimary,
    onInverseSurface: onSurfacePrimary,
    inversePrimary: safeTealLight,
  );

  /// Dark color scheme (deep navy/charcoal backgrounds)
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: safeTealLight, // Teal for primary actions on dark
    onPrimary: Colors.black,
    primaryContainer: safeTealDark,
    onPrimaryContainer: Colors.white,
    secondary: surfaceSecondaryVariant,
    onSecondary: onSurfaceSecondary,
    secondaryContainer: surfacePrimaryVariant,
    onSecondaryContainer: onSurfacePrimary,
    tertiary: safeTealLight,
    onTertiary: Colors.black,
    tertiaryContainer: safeTealDark,
    onTertiaryContainer: Colors.white,
    error: emergencyRedLight,
    onError: Colors.black,
    errorContainer: emergencyRedDark,
    onErrorContainer: emergencyRedContainer,
    surface: surfacePrimary,
    onSurface: onSurfacePrimary,
    surfaceContainerHighest: surfacePrimaryVariant,
    surfaceContainerHigh: surfacePrimaryContainer,
    surfaceContainer: surfacePrimaryVariant,
    surfaceContainerLow: surfacePrimary,
    surfaceContainerLowest: Color(0xFF020617), // Slate 950 darker
    onSurfaceVariant: onSurfacePrimaryVariant,
    outline: borderPrimary,
    outlineVariant: borderPrimary,
    shadow: shadowColor,
    scrim: shadowColor,
    inverseSurface: surfaceSecondary,
    onInverseSurface: onSurfaceSecondary,
    inversePrimary: safeTeal,
  );

  // =========================================================================
  // UTILITY METHODS
  // =========================================================================

  /// Get color scheme for current brightness
  static ColorScheme colorSchemeOf(BuildContext context) {
    return Theme.of(context).colorScheme;
  }

  /// Check if current theme is dark
  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// Get semantic emergency red (works in both themes)
  static Color get emergency => emergencyRed;

  /// Get semantic warning amber (works in both themes)
  static Color get warning => warningAmber;

  /// Get semantic safe teal (works in both themes)
  static Color get safe => safeTeal;

  /// Get surface color for current theme
  static Color surface(BuildContext context) {
    return Theme.of(context).colorScheme.surface;
  }

  /// Get on-surface color for current theme
  static Color onSurface(BuildContext context) {
    return Theme.of(context).colorScheme.onSurface;
  }
}

/// Extension for easy access to SaforaColors from BuildContext
extension SaforaColorsContext on BuildContext {
  ColorScheme get saforaColors => SaforaColors.colorSchemeOf(this);
  bool get isDarkTheme => SaforaColors.isDark(this);
  Color get emergencyRed => SaforaColors.emergencyRed;
  Color get warningAmber => SaforaColors.warningAmber;
  Color get safeTeal => SaforaColors.safeTeal;
}