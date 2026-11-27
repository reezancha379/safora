/// SAFORA Complete Theme Configuration
///
/// Combines colors, typography, and component themes into a complete
/// ThemeData for both light and dark modes with RTL support.

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

/// SAFORA application theme
class SaforaTheme {
  // Private constructor
  SaforaTheme._();

  // =========================================================================
  // COMPONENT THEMES
  // =========================================================================

  /// AppBar theme for both light and dark
  static AppBarTheme _appBarTheme(ColorScheme colorScheme, TextTheme textTheme) {
    return AppBarTheme(
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 1,
      shadowColor: colorScheme.shadow,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: SaforaTypography.weightSemiBold,
      ),
      centerTitle: false,
      toolbarHeight: 56,
      toolbarTextStyle: textTheme.titleMedium,
      iconTheme: IconThemeData(
        color: colorScheme.onSurface,
        size: 24,
      ),
      actionsIconTheme: IconThemeData(
        color: colorScheme.onSurface,
        size: 24,
      ),
    );
  }

  /// Bottom navigation bar theme
  static BottomNavigationBarThemeData _bottomNavTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return BottomNavigationBarThemeData(
      backgroundColor: colorScheme.surface,
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: colorScheme.onSurfaceVariant,
      selectedLabelStyle: textTheme.labelSmall?.copyWith(
        fontWeight: SaforaTypography.weightMedium,
      ),
      unselectedLabelStyle: textTheme.labelSmall?.copyWith(
        fontWeight: SaforaTypography.weightRegular,
      ),
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
    );
  }

  /// Card theme
  static CardThemeData _cardTheme(ColorScheme colorScheme) {
    return CardThemeData(
      color: colorScheme.surfaceContainer,
      surfaceTintColor: Colors.transparent,
      elevation: 1,
      shadowColor: colorScheme.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: colorScheme.outlineVariant,
          width: 0.5,
        ),
      ),
      margin: const EdgeInsets.all(8),
    );
  }

  /// Elevated button theme (primary actions)
  static ElevatedButtonThemeData _elevatedButtonTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        disabledBackgroundColor: colorScheme.surfaceContainerHighest,
        disabledForegroundColor: colorScheme.onSurfaceVariant,
        elevation: 1,
        shadowColor: colorScheme.shadow,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        minimumSize: const Size(88, 48), // Accessible touch target
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: textTheme.labelLarge?.copyWith(
          fontWeight: SaforaTypography.weightSemiBold,
        ),
        side: BorderSide.none,
      ).copyWith(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return colorScheme.onPrimary.withValues(alpha: 0.1);
          }
          if (states.contains(WidgetState.hovered)) {
            return colorScheme.onPrimary.withValues(alpha: 0.05);
          }
          if (states.contains(WidgetState.focused)) {
            return colorScheme.onPrimary.withValues(alpha: 0.1);
          }
          return null;
        }),
      ),
    );
  }

  /// Filled button theme (emergency/SOS actions)
  static FilledButtonThemeData _filledButtonTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: SaforaColors.emergencyRed,
        foregroundColor: Colors.white,
        disabledBackgroundColor: SaforaColors.emergencyRed.withValues(alpha: 0.3),
        disabledForegroundColor: Colors.white.withValues(alpha: 0.5),
        elevation: 2,
        shadowColor: SaforaColors.emergencyRed.withValues(alpha: 0.3),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        minimumSize: const Size(120, 56), // Large touch target for emergency
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: SaforaTypography.sosButton,
      ).copyWith(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return Colors.white.withValues(alpha: 0.15);
          }
          if (states.contains(WidgetState.hovered)) {
            return Colors.white.withValues(alpha: 0.08);
          }
          if (states.contains(WidgetState.focused)) {
            return Colors.white.withValues(alpha: 0.15);
          }
          return null;
        }),
      ),
    );
  }

  /// Outlined button theme (secondary actions)
  static OutlinedButtonThemeData _outlinedButtonTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.primary,
        disabledForegroundColor: colorScheme.onSurfaceVariant,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        minimumSize: const Size(88, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: textTheme.labelLarge?.copyWith(
          fontWeight: SaforaTypography.weightMedium,
        ),
        side: BorderSide(
          color: colorScheme.outline,
          width: 1.5,
        ),
      ).copyWith(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return colorScheme.primary.withValues(alpha: 0.1);
          }
          if (states.contains(WidgetState.hovered)) {
            return colorScheme.primary.withValues(alpha: 0.05);
          }
          if (states.contains(WidgetState.focused)) {
            return colorScheme.primary.withValues(alpha: 0.1);
          }
          return null;
        }),
      ),
    );
  }

  /// Text button theme (tertiary actions)
  static TextButtonThemeData _textButtonTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.primary,
        disabledForegroundColor: colorScheme.onSurfaceVariant,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        minimumSize: const Size(64, 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: textTheme.labelLarge?.copyWith(
          fontWeight: SaforaTypography.weightMedium,
        ),
      ).copyWith(
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return colorScheme.primary.withValues(alpha: 0.1);
          }
          if (states.contains(WidgetState.hovered)) {
            return colorScheme.primary.withValues(alpha: 0.05);
          }
          if (states.contains(WidgetState.focused)) {
            return colorScheme.primary.withValues(alpha: 0.1);
          }
          return null;
        }),
      ),
    );
  }

  /// Input decoration theme (forms, search)
  static InputDecorationTheme _inputDecorationTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    final OutlineInputBorder defaultBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: colorScheme.outline, width: 1),
    );

    return InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainerHighest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      labelStyle: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      hintStyle: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
      ),
      errorStyle: textTheme.bodySmall?.copyWith(
        color: colorScheme.error,
      ),
      floatingLabelStyle: textTheme.bodySmall?.copyWith(
        color: colorScheme.primary,
        fontWeight: SaforaTypography.weightMedium,
      ),
      border: defaultBorder,
      enabledBorder: defaultBorder,
      focusedBorder: defaultBorder.copyWith(
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      errorBorder: defaultBorder.copyWith(
        borderSide: BorderSide(color: colorScheme.error, width: 1),
      ),
      focusedErrorBorder: defaultBorder.copyWith(
        borderSide: BorderSide(color: colorScheme.error, width: 2),
      ),
      disabledBorder: defaultBorder.copyWith(
        borderSide: BorderSide(
          color: colorScheme.outline.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      prefixIconColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colorScheme.onSurfaceVariant.withValues(alpha: 0.4);
        }
        if (states.contains(WidgetState.focused)) {
          return colorScheme.primary;
        }
        return colorScheme.onSurfaceVariant;
      }),
      suffixIconColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colorScheme.onSurfaceVariant.withValues(alpha: 0.4);
        }
        if (states.contains(WidgetState.focused)) {
          return colorScheme.primary;
        }
        return colorScheme.onSurfaceVariant;
      }),
    );
  }

  /// Chip theme (filter chips, action chips)
  static ChipThemeData _chipTheme(ColorScheme colorScheme, TextTheme textTheme) {
    return ChipThemeData(
      backgroundColor: colorScheme.surfaceContainerHighest,
      disabledColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      selectedColor: colorScheme.primaryContainer,
      secondarySelectedColor: colorScheme.secondaryContainer,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      labelStyle: textTheme.labelMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      secondaryLabelStyle: textTheme.labelMedium?.copyWith(
        color: colorScheme.onSecondaryContainer,
      ),
      brightness: colorScheme.brightness,
      elevation: 0,
      pressElevation: 1,
      shadowColor: colorScheme.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colorScheme.outlineVariant, width: 1),
      ),
      showCheckmark: false,
    );
  }

  /// Dialog theme
  static DialogThemeData _dialogTheme(ColorScheme colorScheme, TextTheme textTheme) {
    return DialogThemeData(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shadowColor: colorScheme.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: SaforaTypography.weightSemiBold,
        color: colorScheme.onSurface,
      ),
      contentTextStyle: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      alignment: Alignment.center,
    );
  }

  /// Bottom sheet theme
  static BottomSheetThemeData _bottomSheetTheme(ColorScheme colorScheme) {
    return BottomSheetThemeData(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shadowColor: colorScheme.shadow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      modalBackgroundColor: colorScheme.surface,
      constraints: const BoxConstraints(minHeight: 100),
      dragHandleColor: colorScheme.onSurfaceVariant,
      showDragHandle: true,
    );
  }

  /// Navigation rail theme (for larger screens)
  static NavigationRailThemeData _navigationRailTheme(
    ColorScheme colorScheme,
    TextTheme textTheme,
  ) {
    return NavigationRailThemeData(
      backgroundColor: colorScheme.surface,
      selectedIconTheme: IconThemeData(color: colorScheme.primary, size: 24),
      unselectedIconTheme: IconThemeData(color: colorScheme.onSurfaceVariant, size: 24),
      selectedLabelTextStyle: textTheme.labelSmall?.copyWith(
        fontWeight: SaforaTypography.weightMedium,
        color: colorScheme.primary,
      ),
      unselectedLabelTextStyle: textTheme.labelSmall?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      indicatorColor: colorScheme.primaryContainer,
      labelType: NavigationRailLabelType.all,
      useIndicator: true,
    );
  }

  /// Tab bar theme
  static TabBarThemeData _tabBarTheme(ColorScheme colorScheme, TextTheme textTheme) {
    return TabBarThemeData(
      labelColor: colorScheme.primary,
      unselectedLabelColor: colorScheme.onSurfaceVariant,
      indicatorColor: colorScheme.primary,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: colorScheme.outlineVariant,
      labelStyle: textTheme.labelLarge?.copyWith(
        fontWeight: SaforaTypography.weightMedium,
      ),
      unselectedLabelStyle: textTheme.labelLarge?.copyWith(
        fontWeight: SaforaTypography.weightRegular,
      ),
      tabAlignment: TabAlignment.fill,
    );
  }

  /// Floating action button theme
  static FloatingActionButtonThemeData _fabTheme(ColorScheme colorScheme) {
    return FloatingActionButtonThemeData(
      backgroundColor: SaforaColors.emergencyRed,
      foregroundColor: Colors.white,
      disabledBackgroundColor: SaforaColors.emergencyRed.withValues(alpha: 0.3),
      disabledForegroundColor: Colors.white.withValues(alpha: 0.5),
      elevation: 4,
      focusElevation: 6,
      hoverElevation: 6,
      highlightElevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      extendedTextStyle: SaforaTypography.sosButton,
      extendedPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    );
  }

  /// Divider theme
  static DividerThemeData _dividerTheme(ColorScheme colorScheme) {
    return DividerThemeData(
      color: colorScheme.outlineVariant,
      thickness: 0.5,
      space: 1,
      indent: 0,
      endIndent: 0,
    );
  }

  /// List tile theme
  static ListTileThemeData _listTileTheme(ColorScheme colorScheme, TextTheme textTheme) {
    return ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      titleTextStyle: textTheme.titleMedium?.copyWith(
        color: colorScheme.onSurface,
        fontWeight: SaforaTypography.weightMedium,
      ),
      subtitleTextStyle: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      leadingAndTrailingTextStyle: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      iconColor: colorScheme.onSurfaceVariant,
      selectedColor: colorScheme.primary,
      selectedTileColor: colorScheme.primaryContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      tileColor: Colors.transparent,
      selectedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: colorScheme.primary, width: 2),
      ),
      horizontalTitleGap: 16,
      minVerticalPadding: 12,
    );
  }

  /// Tooltip theme
  static TooltipThemeData _tooltipTheme(ColorScheme colorScheme, TextTheme textTheme) {
    return TooltipThemeData(
      decoration: BoxDecoration(
        color: colorScheme.inverseSurface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: textTheme.bodySmall?.copyWith(
        color: colorScheme.onInverseSurface,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.all(8),
      verticalOffset: 8,
      preferBelow: true,
      excludeFromSemantics: false,
    );
  }

  /// Snack bar theme
  static SnackBarThemeData _snackBarTheme(ColorScheme colorScheme, TextTheme textTheme) {
    return SnackBarThemeData(
      backgroundColor: colorScheme.inverseSurface,
      contentTextStyle: textTheme.bodyMedium?.copyWith(
        color: colorScheme.onInverseSurface,
      ),
      actionTextColor: colorScheme.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 6,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }

  /// Progress indicator theme
  static ProgressIndicatorThemeData _progressIndicatorTheme(ColorScheme colorScheme) {
    return ProgressIndicatorThemeData(
      color: colorScheme.primary,
      linearTrackColor: colorScheme.surfaceContainerHighest,
      circularTrackColor: colorScheme.surfaceContainerHighest,
    );
  }

  /// Slider theme
  static SliderThemeData _sliderTheme(ColorScheme colorScheme) {
    return SliderThemeData(
      activeTrackColor: colorScheme.primary,
      inactiveTrackColor: colorScheme.surfaceContainerHighest,
      thumbColor: colorScheme.primary,
      overlayColor: colorScheme.primary.withValues(alpha: 0.1),
      valueIndicatorColor: colorScheme.primary,
      valueIndicatorTextStyle: SaforaTypography.lightTextTheme.bodySmall?.copyWith(
        color: Colors.white,
      ),
      trackHeight: 4,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
      overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
    );
  }

  /// Switch theme
  static SwitchThemeData _switchTheme(ColorScheme colorScheme) {
    return SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return colorScheme.primary;
        }
        if (states.contains(WidgetState.disabled)) {
          return colorScheme.onSurfaceVariant.withValues(alpha: 0.3);
        }
        return colorScheme.surfaceContainerHighest;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return colorScheme.primary.withValues(alpha: 0.5);
        }
        if (states.contains(WidgetState.disabled)) {
          return colorScheme.surfaceContainerHighest.withValues(alpha: 0.5);
        }
        return colorScheme.surfaceContainerHighest;
      }),
      trackOutlineColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return colorScheme.primary;
        }
        return colorScheme.outline;
      }),
    );
  }

  /// Checkbox theme
  static CheckboxThemeData _checkboxTheme(ColorScheme colorScheme) {
    return CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return colorScheme.primary;
        }
        if (states.contains(WidgetState.disabled)) {
          return colorScheme.surfaceContainerHighest;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(colorScheme.onPrimary),
      side: WidgetStateBorderSide.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return BorderSide(color: colorScheme.primary, width: 2);
        }
        if (states.contains(WidgetState.disabled)) {
          return BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.5),
            width: 1.5,
          );
        }
        return BorderSide(color: colorScheme.outline, width: 1.5);
      }),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.comfortable,
    );
  }

  /// Radio theme
  static RadioThemeData _radioTheme(ColorScheme colorScheme) {
    return RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return colorScheme.primary;
        }
        if (states.contains(WidgetState.disabled)) {
          return colorScheme.onSurfaceVariant.withValues(alpha: 0.3);
        }
        return colorScheme.onSurfaceVariant;
      }),
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.comfortable,
    );
  }

  // =========================================================================
  // COMPLETE THEME DATA FACTORIES
  // =========================================================================

  /// Light theme data
  static ThemeData lightTheme = _buildTheme(
    colorScheme: SaforaColors.lightColorScheme,
    textTheme: SaforaTypography.lightTextTheme,
    brightness: Brightness.light,
  );

  /// Dark theme data
  static ThemeData darkTheme = _buildTheme(
    colorScheme: SaforaColors.darkColorScheme,
    textTheme: SaforaTypography.darkTextTheme,
    brightness: Brightness.dark,
  );

  /// Build complete ThemeData
  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required TextTheme textTheme,
    required Brightness brightness,
  }) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      textTheme: textTheme,
      fontFamily: SaforaTypography.fontFamily,

      // Component themes
      appBarTheme: _appBarTheme(colorScheme, textTheme),
      bottomNavigationBarTheme: _bottomNavTheme(colorScheme, textTheme),
      cardTheme: _cardTheme(colorScheme),
      elevatedButtonTheme: _elevatedButtonTheme(colorScheme, textTheme),
      filledButtonTheme: _filledButtonTheme(colorScheme, textTheme),
      outlinedButtonTheme: _outlinedButtonTheme(colorScheme, textTheme),
      textButtonTheme: _textButtonTheme(colorScheme, textTheme),
      inputDecorationTheme: _inputDecorationTheme(colorScheme, textTheme),
      chipTheme: _chipTheme(colorScheme, textTheme),
      dialogTheme: _dialogTheme(colorScheme, textTheme),
      bottomSheetTheme: _bottomSheetTheme(colorScheme),
      navigationRailTheme: _navigationRailTheme(colorScheme, textTheme),
      tabBarTheme: _tabBarTheme(colorScheme, textTheme),
      floatingActionButtonTheme: _fabTheme(colorScheme),
      dividerTheme: _dividerTheme(colorScheme),
      listTileTheme: _listTileTheme(colorScheme, textTheme),
      tooltipTheme: _tooltipTheme(colorScheme, textTheme),
      snackBarTheme: _snackBarTheme(colorScheme, textTheme),
      progressIndicatorTheme: _progressIndicatorTheme(colorScheme),
      sliderTheme: _sliderTheme(colorScheme),
      switchTheme: _switchTheme(colorScheme),
      checkboxTheme: _checkboxTheme(colorScheme),
      radioTheme: _radioTheme(colorScheme),

      // Platform overrides
      platform: TargetPlatform.android, // Will be overridden per platform

      // Visual density
      visualDensity: VisualDensity.adaptivePlatformDensity,

      // Page transitions
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: ZoomPageTransitionsBuilder(),
          TargetPlatform.linux: ZoomPageTransitionsBuilder(),
        },
      ),
    );
  }
}

/// Extension for easy theme access
extension SaforaThemeExtension on BuildContext {
  ThemeData get saforaTheme => Theme.of(this);
  ColorScheme get saforaColorScheme => Theme.of(this).colorScheme;
  TextTheme get saforaTextTheme => Theme.of(this).textTheme;
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}