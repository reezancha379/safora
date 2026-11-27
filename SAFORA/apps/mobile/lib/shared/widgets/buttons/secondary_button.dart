/// Secondary Button - Outlined Actions
///
/// Outlined button for secondary actions, less prominent than primary.
/// Also includes TextButton for tertiary/ghost actions.

import 'package:flutter/material.dart';
import '../../../theme/app_typography.dart';

/// Outlined secondary button
class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool isLoading;
  final bool disabled;
  final String? semanticLabel;
  final String? tooltip;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? borderColor;
  final Color? textColor;

  const SecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.disabled = false,
    this.semanticLabel,
    this.tooltip,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.borderColor,
    this.textColor,
  });

  /// Factory for "Cancel" button
  factory SecondaryButton.cancel({
    Key? key,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool disabled = false,
  }) {
    return SecondaryButton(
      key: key,
      label: 'Cancel',
      icon: Icons.close,
      onPressed: onPressed,
      isLoading: isLoading,
      disabled: disabled,
      semanticLabel: 'Cancel action',
    );
  }

  /// Factory for "Back" button
  factory SecondaryButton.back({
    Key? key,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool disabled = false,
  }) {
    return SecondaryButton(
      key: key,
      label: 'Back',
      icon: Icons.arrow_back,
      onPressed: onPressed,
      isLoading: isLoading,
      disabled: disabled,
      semanticLabel: 'Go back',
    );
  }

  /// Factory for "Learn More" button
  factory SecondaryButton.learnMore({
    Key? key,
    required VoidCallback? onPressed,
    bool disabled = false,
  }) {
    return SecondaryButton(
      key: key,
      label: 'Learn More',
      trailingIcon: Icons.arrow_forward_ios,
      onPressed: onPressed,
      disabled: disabled,
      semanticLabel: 'Learn more about this topic',
    );
  }

  /// Factory for "View All" button
  factory SecondaryButton.viewAll({
    Key? key,
    required VoidCallback? onPressed,
    bool disabled = false,
  }) {
    return SecondaryButton(
      key: key,
      label: 'View All',
      trailingIcon: Icons.arrow_forward_ios,
      onPressed: onPressed,
      disabled: disabled,
      semanticLabel: 'View all items',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isEnabled = onPressed != null && !disabled && !isLoading;

    final effectiveBorderColor = borderColor ?? colorScheme.outline;
    final effectiveTextColor = textColor ?? colorScheme.primary;

    final button = OutlinedButton(
      onPressed: isEnabled ? onPressed : null,
      style: _buttonStyle(context, effectiveBorderColor, effectiveTextColor),
      child: _buildChild(context, effectiveTextColor),
    );

    final semanticButton = Semantics(
      label: semanticLabel ?? label,
      button: true,
      enabled: isEnabled,
      child: button,
    );

    if (tooltip != null) {
      return Tooltip(
        message: tooltip!,
        child: semanticButton,
      );
    }

    return semanticButton;
  }

  Widget _buildChild(BuildContext context, Color textColor) {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(textColor),
        ),
      );
    }

    final children = <Widget>[];

    if (icon != null) {
      children.add(Icon(icon, size: 20, color: textColor));
      children.add(const SizedBox(width: 8));
    }

    children.add(
      Flexible(
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            fontWeight: SaforaTypography.weightMedium,
            color: textColor,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );

    if (trailingIcon != null) {
      children.add(const SizedBox(width: 8));
      children.add(Icon(trailingIcon, size: 16, color: textColor));
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }

  ButtonStyle _buttonStyle(
    BuildContext context,
    Color borderColor,
    Color textColor,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return OutlinedButton.styleFrom(
      foregroundColor: textColor,
      disabledForegroundColor: colorScheme.onSurfaceVariant,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      minimumSize: Size(width ?? 88, height ?? 48),
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(10),
      ),
      textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
        fontWeight: SaforaTypography.weightMedium,
        color: textColor,
      ),
      side: BorderSide(
        color: borderColor,
        width: 1.5,
      ),
    ).copyWith(
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return textColor.withValues(alpha: 0.1);
        }
        if (states.contains(WidgetState.hovered)) {
          return textColor.withValues(alpha: 0.05);
        }
        if (states.contains(WidgetState.focused)) {
          return textColor.withValues(alpha: 0.1);
        }
        return null;
      }),
      tapTargetSize: MaterialTapTargetSize.padded,
    );
  }
}

/// Tertiary/Ghost button - TextButton for subtle actions
class TertiaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool disabled;
  final String? semanticLabel;
  final String? tooltip;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? textColor;

  const TertiaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.disabled = false,
    this.semanticLabel,
    this.tooltip,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.textColor,
  });

  /// Factory for "Skip" button
  factory TertiaryButton.skip({
    Key? key,
    required VoidCallback? onPressed,
    bool disabled = false,
  }) {
    return TertiaryButton(
      key: key,
      label: 'Skip',
      onPressed: onPressed,
      disabled: disabled,
      semanticLabel: 'Skip this step',
    );
  }

  /// Factory for "Not Now" button
  factory TertiaryButton.notNow({
    Key? key,
    required VoidCallback? onPressed,
    bool disabled = false,
  }) {
    return TertiaryButton(
      key: key,
      label: 'Not Now',
      onPressed: onPressed,
      disabled: disabled,
      semanticLabel: 'Do this later',
    );
  }

  /// Factory for "Settings" link button
  factory TertiaryButton.settings({
    Key? key,
    required VoidCallback? onPressed,
    bool disabled = false,
  }) {
    return TertiaryButton(
      key: key,
      label: 'Settings',
      icon: Icons.settings_outlined,
      onPressed: onPressed,
      disabled: disabled,
      semanticLabel: 'Open settings',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isEnabled = onPressed != null && !disabled && !isLoading;
    final effectiveTextColor = textColor ?? colorScheme.primary;

    final button = TextButton(
      onPressed: isEnabled ? onPressed : null,
      style: _buttonStyle(context, effectiveTextColor),
      child: _buildChild(context, effectiveTextColor),
    );

    final semanticButton = Semantics(
      label: semanticLabel ?? label,
      button: true,
      enabled: isEnabled,
      child: button,
    );

    if (tooltip != null) {
      return Tooltip(
        message: tooltip!,
        child: semanticButton,
      );
    }

    return semanticButton;
  }

  Widget _buildChild(BuildContext context, Color textColor) {
    if (isLoading) {
      return SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(
          strokeWidth: 1.5,
          valueColor: AlwaysStoppedAnimation<Color>(textColor),
        ),
      );
    }

    final children = <Widget>[];

    if (icon != null) {
      children.add(Icon(icon, size: 18, color: textColor));
      children.add(const SizedBox(width: 6));
    }

    children.add(
      Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          fontWeight: SaforaTypography.weightMedium,
          color: textColor,
        ),
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }

  ButtonStyle _buttonStyle(BuildContext context, Color textColor) {
    final colorScheme = Theme.of(context).colorScheme;

    return TextButton.styleFrom(
      foregroundColor: textColor,
      disabledForegroundColor: colorScheme.onSurfaceVariant,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      minimumSize: Size(width ?? 64, height ?? 40),
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(8),
      ),
      textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
        fontWeight: SaforaTypography.weightMedium,
        color: textColor,
      ),
    ).copyWith(
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return textColor.withValues(alpha: 0.1);
        }
        if (states.contains(WidgetState.hovered)) {
          return textColor.withValues(alpha: 0.05);
        }
        if (states.contains(WidgetState.focused)) {
          return textColor.withValues(alpha: 0.1);
        }
        return null;
      }),
      tapTargetSize: MaterialTapTargetSize.padded,
    );
  }
}