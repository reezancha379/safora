/// Primary Button - Standard Primary Actions
///
/// Elevated button for primary actions in the app.
/// Uses the theme's primary color with accessible touch targets.

import 'package:flutter/material.dart';
import '../../../theme/app_typography.dart';

/// Primary button for main actions
class PrimaryButton extends StatelessWidget {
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

  const PrimaryButton({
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
  });

  /// Factory for "Continue" button
  factory PrimaryButton.continueAction({
    Key? key,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool disabled = false,
  }) {
    return PrimaryButton(
      key: key,
      label: 'Continue',
      icon: Icons.arrow_forward,
      onPressed: onPressed,
      isLoading: isLoading,
      disabled: disabled,
      semanticLabel: 'Continue to next step',
    );
  }

  /// Factory for "Save" button
  factory PrimaryButton.save({
    Key? key,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool disabled = false,
  }) {
    return PrimaryButton(
      key: key,
      label: 'Save',
      icon: Icons.save_outlined,
      onPressed: onPressed,
      isLoading: isLoading,
      disabled: disabled,
      semanticLabel: 'Save changes',
    );
  }

  /// Factory for "Search" button
  factory PrimaryButton.search({
    Key? key,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool disabled = false,
  }) {
    return PrimaryButton(
      key: key,
      label: 'Search',
      icon: Icons.search,
      onPressed: onPressed,
      isLoading: isLoading,
      disabled: disabled,
      semanticLabel: 'Search guides',
    );
  }

  /// Factory for "Download" button
  factory PrimaryButton.download({
    Key? key,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool disabled = false,
  }) {
    return PrimaryButton(
      key: key,
      label: 'Download',
      icon: Icons.download_outlined,
      onPressed: onPressed,
      isLoading: isLoading,
      disabled: disabled,
      semanticLabel: 'Download for offline use',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isEnabled = onPressed != null && !disabled && !isLoading;

    final button = ElevatedButton(
      onPressed: isEnabled ? onPressed : null,
      style: _buttonStyle(context),
      child: _buildChild(context),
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

  Widget _buildChild(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      );
    }

    final children = <Widget>[];

    if (icon != null) {
      children.add(Icon(icon, size: 20));
      children.add(const SizedBox(width: 8));
    }

    children.add(
      Flexible(
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            fontWeight: SaforaTypography.weightSemiBold,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );

    if (trailingIcon != null) {
      children.add(const SizedBox(width: 8));
      children.add(Icon(trailingIcon, size: 20));
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }

  ButtonStyle _buttonStyle(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ElevatedButton.styleFrom(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      disabledBackgroundColor: colorScheme.surfaceContainerHighest,
      disabledForegroundColor: colorScheme.onSurfaceVariant,
      elevation: 1,
      shadowColor: colorScheme.shadow,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      minimumSize: Size(width ?? 88, height ?? 48),
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(10),
      ),
      textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
        fontWeight: SaforaTypography.weightSemiBold,
      ),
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
      tapTargetSize: MaterialTapTargetSize.padded,
    );
  }
}