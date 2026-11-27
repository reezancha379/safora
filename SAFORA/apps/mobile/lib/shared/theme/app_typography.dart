/// SAFORA Typography System
///
/// Based on design.md specifications:
/// - System sans-serif
/// - Strong hierarchy
/// - Body text 16sp minimum where practical
/// - Buttons and touch targets comfortably large
/// - Accessible scaling support

import 'package:flutter/material.dart';
import 'app_colors.dart';

/// SAFORA typography tokens with semantic naming for emergency contexts
class SaforaTypography {
  // Private constructor
  SaforaTypography._();

  // =========================================================================
  // FONT FAMILIES
  // =========================================================================

  /// Primary font family - system sans-serif
  static const String fontFamily = 'system';

  /// Monospace font for code, timestamps, coordinates
  static const String fontFamilyMono = 'monospace';

  // =========================================================================
  // FONT SIZES (in logical pixels - scale with system text scale factor)
  // =========================================================================

  // Display styles (largest)
  static const double displayLargeSize = 57.0;
  static const double displayMediumSize = 45.0;
  static const double displaySmallSize = 36.0;

  // Headline styles
  static const double headlineLargeSize = 32.0;
  static const double headlineMediumSize = 28.0;
  static const double headlineSmallSize = 24.0;

  // Title styles
  static const double titleLargeSize = 22.0;
  static const double titleMediumSize = 18.0;
  static const double titleSmallSize = 16.0;

  // Body styles (16sp minimum for body text)
  static const double bodyLargeSize = 16.0;
  static const double bodyMediumSize = 14.0;
  static const double bodySmallSize = 12.0;

  // Label styles
  static const double labelLargeSize = 14.0;
  static const double labelMediumSize = 12.0;
  static const double labelSmallSize = 11.0;

  // =========================================================================
  // FONT WEIGHTS
  // =========================================================================

  static const FontWeight weightLight = FontWeight.w300;
  static const FontWeight weightRegular = FontWeight.w400;
  static const FontWeight weightMedium = FontWeight.w500;
  static const FontWeight weightSemiBold = FontWeight.w600;
  static const FontWeight weightBold = FontWeight.w700;

  // =========================================================================
  // LINE HEIGHTS (as multipliers of font size)
  // =========================================================================

  static const double lineHeightTight = 1.1;
  static const double lineHeightNormal = 1.4;
  static const double lineHeightRelaxed = 1.6;

  // =========================================================================
  // LETTER SPACING
  // =========================================================================

  static const double letterSpacingNormal = 0.0;
  static const double letterSpacingWide = 0.5;
  static const double letterSpacingWider = 1.0;

  // =========================================================================
  // TEXT STYLES - LIGHT THEME
  // =========================================================================

  static const TextStyle _displayLargeLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: displayLargeSize,
    fontWeight: weightBold,
    height: lineHeightTight,
    letterSpacing: -0.5,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _displayMediumLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: displayMediumSize,
    fontWeight: weightBold,
    height: lineHeightTight,
    letterSpacing: -0.25,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _displaySmallLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: displaySmallSize,
    fontWeight: weightBold,
    height: lineHeightTight,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _headlineLargeLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: headlineLargeSize,
    fontWeight: weightBold,
    height: lineHeightNormal,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _headlineMediumLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: headlineMediumSize,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _headlineSmallLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: headlineSmallSize,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _titleLargeLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: titleLargeSize,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _titleMediumLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: titleMediumSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.15,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _titleSmallLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: titleSmallSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.1,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _bodyLargeLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodyLargeSize,
    fontWeight: weightRegular,
    height: lineHeightRelaxed,
    letterSpacing: 0.15,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _bodyMediumLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodyMediumSize,
    fontWeight: weightRegular,
    height: lineHeightRelaxed,
    letterSpacing: 0.25,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _bodySmallLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodySmallSize,
    fontWeight: weightRegular,
    height: lineHeightNormal,
    letterSpacing: 0.4,
    color: SaforaColors.onSurfaceSecondaryMuted,
  );

  static const TextStyle _labelLargeLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: labelLargeSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.1,
    color: SaforaColors.onSurfaceSecondary,
  );

  static const TextStyle _labelMediumLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: labelMediumSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.5,
    color: SaforaColors.onSurfaceSecondaryVariant,
  );

  static const TextStyle _labelSmallLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: labelSmallSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.5,
    color: SaforaColors.onSurfaceSecondaryMuted,
  );

  // =========================================================================
  // TEXT STYLES - DARK THEME
  // =========================================================================

  static const TextStyle _displayLargeDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: displayLargeSize,
    fontWeight: weightBold,
    height: lineHeightTight,
    letterSpacing: -0.5,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _displayMediumDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: displayMediumSize,
    fontWeight: weightBold,
    height: lineHeightTight,
    letterSpacing: -0.25,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _displaySmallDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: displaySmallSize,
    fontWeight: weightBold,
    height: lineHeightTight,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _headlineLargeDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: headlineLargeSize,
    fontWeight: weightBold,
    height: lineHeightNormal,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _headlineMediumDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: headlineMediumSize,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _headlineSmallDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: headlineSmallSize,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _titleLargeDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: titleLargeSize,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
    letterSpacing: 0.0,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _titleMediumDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: titleMediumSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.15,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _titleSmallDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: titleSmallSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.1,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _bodyLargeDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodyLargeSize,
    fontWeight: weightRegular,
    height: lineHeightRelaxed,
    letterSpacing: 0.15,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _bodyMediumDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodyMediumSize,
    fontWeight: weightRegular,
    height: lineHeightRelaxed,
    letterSpacing: 0.25,
    color: SaforaColors.onSurfacePrimaryVariant,
  );

  static const TextStyle _bodySmallDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodySmallSize,
    fontWeight: weightRegular,
    height: lineHeightNormal,
    letterSpacing: 0.4,
    color: SaforaColors.onSurfacePrimaryMuted,
  );

  static const TextStyle _labelLargeDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: labelLargeSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.1,
    color: SaforaColors.onSurfacePrimary,
  );

  static const TextStyle _labelMediumDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: labelMediumSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.5,
    color: SaforaColors.onSurfacePrimaryVariant,
  );

  static const TextStyle _labelSmallDark = TextStyle(
    fontFamily: fontFamily,
    fontSize: labelSmallSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.5,
    color: SaforaColors.onSurfacePrimaryMuted,
  );

  // =========================================================================
  // SEMANTIC TEXT STYLES (for specific emergency UI contexts)
  // =========================================================================

  /// SOS Button text - large, bold, high contrast
  static const TextStyle sosButton = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20.0,
    fontWeight: weightBold,
    height: lineHeightNormal,
    letterSpacing: 1.0,
    color: Colors.white,
  );

  /// Emergency action text - prominent but not SOS
  static const TextStyle emergencyAction = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18.0,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
    letterSpacing: 0.5,
    color: SaforaColors.emergencyRed,
  );

  /// Warning text - amber colored
  static const TextStyle warningText = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodyMediumSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.25,
    color: SaforaColors.warningAmber,
  );

  /// Safe/confirmed text - teal colored
  static const TextStyle safeText = TextStyle(
    fontFamily: fontFamily,
    fontSize: bodyMediumSize,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: 0.25,
    color: SaforaColors.safeTeal,
  );

  /// Metadata text - timestamps, sources, versions
  static const TextStyle metadata = TextStyle(
    fontFamily: fontFamilyMono,
    fontSize: bodySmallSize,
    fontWeight: weightRegular,
    height: lineHeightNormal,
    letterSpacing: 0.4,
    color: SaforaColors.onSurfaceSecondaryMuted,
  );

  /// Coordinates/GPS text - monospace
  static const TextStyle coordinates = TextStyle(
    fontFamily: fontFamilyMono,
    fontSize: bodyMediumSize,
    fontWeight: weightRegular,
    height: lineHeightNormal,
    letterSpacing: 0.5,
    color: SaforaColors.onSurfaceSecondaryVariant,
  );

  // =========================================================================
  // TEXT THEME FACTORIES
  // =========================================================================

  /// Light TextTheme
  static TextTheme lightTextTheme = const TextTheme(
    displayLarge: _displayLargeLight,
    displayMedium: _displayMediumLight,
    displaySmall: _displaySmallLight,
    headlineLarge: _headlineLargeLight,
    headlineMedium: _headlineMediumLight,
    headlineSmall: _headlineSmallLight,
    titleLarge: _titleLargeLight,
    titleMedium: _titleMediumLight,
    titleSmall: _titleSmallLight,
    bodyLarge: _bodyLargeLight,
    bodyMedium: _bodyMediumLight,
    bodySmall: _bodySmallLight,
    labelLarge: _labelLargeLight,
    labelMedium: _labelMediumLight,
    labelSmall: _labelSmallLight,
  );

  /// Dark TextTheme
  static TextTheme darkTextTheme = const TextTheme(
    displayLarge: _displayLargeDark,
    displayMedium: _displayMediumDark,
    displaySmall: _displaySmallDark,
    headlineLarge: _headlineLargeDark,
    headlineMedium: _headlineMediumDark,
    headlineSmall: _headlineSmallDark,
    titleLarge: _titleLargeDark,
    titleMedium: _titleMediumDark,
    titleSmall: _titleSmallDark,
    bodyLarge: _bodyLargeDark,
    bodyMedium: _bodyMediumDark,
    bodySmall: _bodySmallDark,
    labelLarge: _labelLargeDark,
    labelMedium: _labelMediumDark,
    labelSmall: _labelSmallDark,
  );

  // =========================================================================
  // UTILITY METHODS
  // =========================================================================

  /// Get TextTheme for current brightness
  static TextTheme textThemeForBrightness(Brightness brightness) {
    return brightness == Brightness.dark ? darkTextTheme : lightTextTheme;
  }

  /// Scale a font size by the system text scale factor
  static double scaledSize(BuildContext context, double baseSize) {
    return baseSize * MediaQuery.of(context).textScaler.scale(1.0);
  }

  /// Create a text style with scaled font size
  static TextStyle scaled(TextStyle style, BuildContext context) {
    return style.copyWith(
      fontSize: scaledSize(context, style.fontSize ?? 14.0),
    );
  }
}

/// Extension for easy access to SaforaTypography from BuildContext
extension SaforaTypographyContext on BuildContext {
  TextTheme get saforaTextTheme => SaforaTypography.textThemeForBrightness(
    Theme.of(this).brightness,
  );

  // Semantic text styles
  TextStyle get sosButtonStyle => SaforaTypography.sosButton;
  TextStyle get emergencyActionStyle => SaforaTypography.emergencyAction;
  TextStyle get warningTextStyle => SaforaTypography.warningText;
  TextStyle get safeTextStyle => SaforaTypography.safeText;
  TextStyle get metadataStyle => SaforaTypography.metadata;
  TextStyle get coordinatesStyle => SaforaTypography.coordinates;
}