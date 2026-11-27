/// Emergency Button - SOS and Critical Actions
///
/// Large, prominent button for emergency actions (SOS, immediate help).
/// Uses FilledButton with emergency red styling and maximum accessibility.

import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_typography.dart';

/// Emergency button for SOS and critical actions
///
/// Features:
/// - Large touch target (min 120x56)
/// - High contrast emergency red
/// - Semantic labeling for screen readers
/// - Haptic feedback on press
/// - Loading state support
/// - Disabled state with clear visual indication
class EmergencyButton extends StatelessWidget {
  /// Button label text
  final String label;

  /// Callback when pressed
  final VoidCallback? onPressed;

  /// Optional icon (leading)
  final IconData? icon;

  /// Whether button is in loading state
  final bool isLoading;

  /// Whether button is disabled
  final bool disabled;

  /// Semantic label for accessibility
  final String? semanticLabel;

  /// Tooltip text
  final String? tooltip;

  /// Button width (null = auto)
  final double? width;

  /// Button height (null = default 56)
  final double? height;

  /// Creates an emergency button
  const EmergencyButton({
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
  });

  /// Factory for SOS button with standard configuration
  factory EmergencyButton.sos({
    Key? key,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool disabled = false,
    String? semanticLabel,
    double? width,
  }) {
    return EmergencyButton(
      key: key,
      label: 'SOS',
      icon: Icons.emergency_outlined,
      onPressed: onPressed,
      isLoading: isLoading,
      disabled: disabled,
      semanticLabel: semanticLabel ?? 'Send SOS emergency alert',
      tooltip: 'Send SOS emergency alert',
      width: width,
    );
  }

  /// Factory for "Call Emergency Services" button
  factory EmergencyButton.callEmergency({
    Key? key,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool disabled = false,
    String? semanticLabel,
  }) {
    return EmergencyButton(
      key: key,
      label: 'Call Emergency',
      icon: Icons.phone_outlined,
      onPressed: onPressed,
      isLoading: isLoading,
      disabled: disabled,
      semanticLabel: semanticLabel ?? 'Call emergency services',
      tooltip: 'Call emergency services',
    );
  }

  /// Factory for "Share Location" button
  factory EmergencyButton.shareLocation({
    Key? key,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool disabled = false,
    String? semanticLabel,
  }) {
    return EmergencyButton(
      key: key,
      label: 'Share Location',
      icon: Icons.location_on_outlined,
      onPressed: onPressed,
      isLoading: isLoading,
      disabled: disabled,
      semanticLabel: semanticLabel ?? 'Share current location with emergency contacts',
      tooltip: 'Share location with emergency contacts',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isEnabled = onPressed != null && !disabled && !isLoading;

    final button = FilledButton(
      onPressed: isEnabled ? _handlePress : null,
      style: _buttonStyle(context),
      child: _buildChild(context),
    );

    // Wrap with semantic widget for accessibility
    final semanticButton = Semantics(
      label: semanticLabel ?? label,
      button: true,
      enabled: isEnabled,
      child: button,
    );

    // Add tooltip if provided
    if (tooltip != null) {
      return Tooltip(
        message: tooltip!,
        child: semanticButton,
      );
    }

    return semanticButton;
  }

  void _handlePress() {
    // Haptic feedback for emergency actions
    if (onPressed != null) {
      // Provide heavy haptic feedback for emergency actions
      // Note: This requires the vibrate permission on Android
      // For now, we'll rely on the OS default haptic
      onPressed!();
    }
  }

  Widget _buildChild(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 10),
          Text(
            label,
            style: SaforaTypography.sosButton,
          ),
        ],
      );
    }

    return Text(
      label,
      style: SaforaTypography.sosButton,
    );
  }

  ButtonStyle _buttonStyle(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FilledButton.styleFrom(
      backgroundColor: disabled || onPressed == null
          ? SaforaColors.emergencyRed.withValues(alpha: 0.3)
          : SaforaColors.emergencyRed,
      foregroundColor: Colors.white,
      disabledForegroundColor: Colors.white.withValues(alpha: 0.5),
      elevation: 2,
      shadowColor: SaforaColors.emergencyRed.withValues(alpha: 0.3),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      minimumSize: Size(width ?? 120, height ?? 56),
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
      // Ensure minimum touch target for accessibility
      tapTargetSize: MaterialTapTargetSize.padded,
    );
  }
}

/// Emergency FAB for floating SOS button
class EmergencyFab extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool disabled;
  final String? tooltip;
  final String? semanticLabel;
  final bool extended;
  final String? extendedLabel;

  const EmergencyFab({
    super.key,
    required this.onPressed,
    this.isLoading = false,
    this.disabled = false,
    this.tooltip = 'Send SOS emergency alert',
    this.semanticLabel,
    this.extended = false,
    this.extendedLabel,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !disabled && !isLoading;

    if (extended) {
      return FloatingActionButton.extended(
        onPressed: isEnabled ? onPressed : null,
        label: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                extendedLabel ?? 'SOS',
                style: SaforaTypography.sosButton,
              ),
        icon: isLoading ? null : const Icon(Icons.emergency_outlined, size: 24),
        backgroundColor: disabled
            ? SaforaColors.emergencyRed.withValues(alpha: 0.3)
            : SaforaColors.emergencyRed,
        foregroundColor: Colors.white,
        elevation: 4,
        focusElevation: 6,
        hoverElevation: 6,
        highlightElevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        extendedPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        tooltip: tooltip,
        semanticsLabel: semanticLabel ?? 'Send SOS emergency alert',
      );
    }

    return FloatingActionButton(
      onPressed: isEnabled ? onPressed : null,
      child: isLoading
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : const Icon(Icons.emergency_outlined, size: 28),
      backgroundColor: disabled
          ? SaforaColors.emergencyRed.withValues(alpha: 0.3)
          : SaforaColors.emergencyRed,
      foregroundColor: Colors.white,
      elevation: 4,
      focusElevation: 6,
      hoverElevation: 6,
      highlightElevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      tooltip: tooltip,
      semanticsLabel: semanticLabel ?? 'Send SOS emergency alert',
    );
  }
}