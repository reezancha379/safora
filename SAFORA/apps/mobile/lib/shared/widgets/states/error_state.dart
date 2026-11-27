/// Error State Widget - Consistent error display with retry
///
/// Based on design.md: "Every network-backed view must support loading,
/// empty, stale, offline, error, and success states."

import 'package:flutter/material.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_typography.dart';

/// Error severity levels
enum ErrorSeverity {
  /// Critical error - app/functionality broken
  critical,
  /// Recoverable error - user can retry
  recoverable,
  /// Warning - degraded functionality
  warning,
  /// Info - non-blocking issue
  info,
}

/// Error state widget with retry capability
class ErrorState extends StatelessWidget {
  final ErrorSeverity severity;
  final String title;
  final String message;
  final String? details;
  final VoidCallback? onRetry;
  final String? retryLabel;
  final VoidCallback? onDismiss;
  final bool showRetry;
  final bool showDismiss;
  final IconData? customIcon;
  final Color? customColor;
  final List<Widget>? actions;

  const ErrorState({
    super.key,
    required this.severity,
    required this.title,
    required this.message,
    this.details,
    this.onRetry,
    this.retryLabel,
    this.onDismiss,
    this.showRetry = true,
    this.showDismiss = false,
    this.customIcon,
    this.customColor,
    this.actions,
  });

  /// Factory for network error
  factory ErrorState.network({
    Key? key,
    String? message,
    VoidCallback? onRetry,
    VoidCallback? onDismiss,
    String? retryLabel,
  }) {
    return ErrorState(
      key: key,
      severity: ErrorSeverity.recoverable,
      title: 'Connection Error',
      message: message ?? 'Unable to connect to the server. Please check your internet connection and try again.',
      onRetry: onRetry,
      onDismiss: onDismiss,
      retryLabel: retryLabel ?? 'Retry',
      showRetry: true,
      showDismiss: true,
    );
  }

  /// Factory for timeout error
  factory ErrorState.timeout({
    Key? key,
    String? message,
    VoidCallback? onRetry,
    String? retryLabel,
  }) {
    return ErrorState(
      key: key,
      severity: ErrorSeverity.recoverable,
      title: 'Request Timeout',
      message: message ?? 'The request took too long to complete. Please try again.',
      onRetry: onRetry,
      retryLabel: retryLabel ?? 'Try Again',
      showRetry: true,
    );
  }

  /// Factory for offline error
  factory ErrorState.offline({
    Key? key,
    String? message,
    VoidCallback? onRetry,
  }) {
    return ErrorState(
      key: key,
      severity: ErrorSeverity.warning,
      title: 'You\'re Offline',
      message: message ?? 'No internet connection detected. Some features may be limited. Content will sync when you\'re back online.',
      onRetry: onRetry,
      retryLabel: 'Retry Connection',
      showRetry: true,
      customIcon: Icons.wifi_off_outlined,
      customColor: SaforaColors.warningAmber,
    );
  }

  /// Factory for permission denied error
  factory ErrorState.permissionDenied({
    Key? key,
    required String permission,
    String? message,
    VoidCallback? onOpenSettings,
  }) {
    return ErrorState(
      key: key,
      severity: ErrorSeverity.critical,
      title: 'Permission Required',
      message: message ?? 'This feature requires $permission permission to work. Please enable it in settings.',
      onRetry: onOpenSettings,
      retryLabel: 'Open Settings',
      showRetry: true,
      customIcon: Icons.lock_outline,
      customColor: SaforaColors.emergencyRed,
    );
  }

  /// Factory for data not found error
  factory ErrorState.notFound({
    Key? key,
    String? resource,
    String? message,
    VoidCallback? onRetry,
  }) {
    return ErrorState(
      key: key,
      severity: ErrorSeverity.info,
      title: 'Not Found',
      message: message ?? '${resource ?? 'The requested content'} could not be found.',
      onRetry: onRetry,
      retryLabel: 'Go Back',
      showRetry: true,
      customIcon: Icons.search_off_outlined,
      customColor: SaforaColors.warningAmber,
    );
  }

  /// Factory for generic error
  factory ErrorState.generic({
    Key? key,
    required String title,
    required String message,
    ErrorSeverity severity = ErrorSeverity.recoverable,
    String? details,
    VoidCallback? onRetry,
    String? retryLabel,
    VoidCallback? onDismiss,
  }) {
    return ErrorState(
      key: key,
      severity: severity,
      title: title,
      message: message,
      details: details,
      onRetry: onRetry,
      retryLabel: retryLabel,
      onDismiss: onDismiss,
      showRetry: onRetry != null,
      showDismiss: onDismiss != null,
    );
  }

  /// Factory for sync error
  factory ErrorState.syncFailed({
    Key? key,
    String? message,
    VoidCallback? onRetry,
    int? failedCount,
  }) {
    return ErrorState(
      key: key,
      severity: ErrorSeverity.recoverable,
      title: 'Sync Failed',
      message: message ?? 'Unable to synchronize your data. Changes are saved locally and will sync when possible.',
      details: failedCount != null ? '$failedCount item${failedCount == 1 ? '' : 's'} pending sync' : null,
      onRetry: onRetry,
      retryLabel: 'Retry Sync',
      showRetry: true,
      customIcon: Icons.cloud_off_outlined,
      customColor: SaforaColors.warningAmber,
    );
  }

  /// Factory for SOS send error
  factory ErrorState.sosFailed({
    Key? key,
    String? message,
    VoidCallback? onRetry,
    bool queued = true,
  }) {
    return ErrorState(
      key: key,
      severity: queued ? ErrorSeverity.warning : ErrorSeverity.critical,
      title: queued ? 'SOS Queued Offline' : 'SOS Failed to Send',
      message: message ?? (queued
          ? 'Your SOS has been saved locally and will be sent when connection is restored.'
          : 'Failed to send SOS. Please try again or use alternative emergency contact methods.'),
      onRetry: onRetry,
      retryLabel: queued ? 'View Queue' : 'Retry Send',
      showRetry: true,
      customIcon: queued ? Icons.pending_outlined : Icons.error_outline,
      customColor: queued ? SaforaColors.warningAmber : SaforaColors.emergencyRed,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final config = _getSeverityConfig(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              _buildIcon(context, config),
              const SizedBox(height: 24),
              // Title
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: SaforaTypography.weightSemiBold,
                  color: colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              // Message
              Text(
                message,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              // Details
              if (details != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 16,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          details!,
                          style: SaforaTypography.metadata.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              // Actions
              const SizedBox(height: 24),
              _buildActions(context, config),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context, _SeverityConfig config) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconColor = customColor ?? config.color;
    final iconData = customIcon ?? config.icon;

    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: iconColor.withValues(alpha: 0.15),
        shape: BoxShape.circle,
        border: Border.all(color: iconColor.withValues(alpha: 0.3), width: 1),
      ),
      child: Icon(iconData, size: 36, color: iconColor),
    );
  }

  Widget _buildActions(BuildContext context, _SeverityConfig config) {
    final colorScheme = Theme.of(context).colorScheme;
    final children = <Widget>[];

    // Custom actions
    if (actions != null && actions!.isNotEmpty) {
      for (final action in actions!) {
        children.add(action);
        children.add(const SizedBox(width: 12));
      }
    } else {
      // Retry button
      if (showRetry && onRetry != null) {
        children.add(
          Flexible(
            child: FilledButton.icon(
              onPressed: onRetry,
              icon: Icon(config.retryIcon, size: 20),
              label: Text(retryLabel ?? config.retryLabel),
              style: FilledButton.styleFrom(
                backgroundColor: customColor ?? config.color,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                minimumSize: const Size(140, 48),
              ),
            ),
          ),
        );
        children.add(const SizedBox(width: 12));
      }

      // Dismiss button
      if (showDismiss && onDismiss != null) {
        children.add(
          Flexible(
            child: OutlinedButton(
              onPressed: onDismiss,
              child: Text(config.dismissLabel),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                minimumSize: const Size(140, 48),
              ),
            ),
          ),
        );
      }
    }

    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12,
      runSpacing: 12,
      children: children,
    );
  }

  _SeverityConfig _getSeverityConfig(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (severity) {
      case ErrorSeverity.critical:
        return _SeverityConfig(
          color: SaforaColors.emergencyRed,
          icon: Icons.error_outline,
          retryIcon: Icons.refresh_outlined,
          retryLabel: 'Try Again',
          dismissLabel: 'Dismiss',
        );
      case ErrorSeverity.recoverable:
        return _SeverityConfig(
          color: colorScheme.primary,
          icon: Icons.wifi_off_outlined,
          retryIcon: Icons.refresh_outlined,
          retryLabel: 'Retry',
          dismissLabel: 'Dismiss',
        );
      case ErrorSeverity.warning:
        return _SeverityConfig(
          color: SaforaColors.warningAmber,
          icon: Icons.warning_amber_outlined,
          retryIcon: Icons.refresh_outlined,
          retryLabel: 'Retry',
          dismissLabel: 'Dismiss',
        );
      case ErrorSeverity.info:
        return _SeverityConfig(
          color: colorScheme.primary,
          icon: Icons.info_outline,
          retryIcon: Icons.arrow_back_outlined,
          retryLabel: 'Go Back',
          dismissLabel: 'Dismiss',
        );
    }
  }
}

/// Configuration for error severity
class _SeverityConfig {
  final Color color;
  final IconData icon;
  final IconData retryIcon;
  final String retryLabel;
  final String dismissLabel;

  const _SeverityConfig({
    required this.color,
    required this.icon,
    required this.retryIcon,
    required this.retryLabel,
    required this.dismissLabel,
  });
}

/// Inline error widget for use within lists/forms
class InlineError extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final String? retryLabel;
  final bool showIcon;
  final Color? color;

  const InlineError({
    super.key,
    required this.message,
    this.onRetry,
    this.retryLabel,
    this.showIcon = true,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final errorColor = color ?? SaforaColors.emergencyRed;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: errorColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: errorColor.withValues(alpha: 0.3), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showIcon) ...[
            Icon(Icons.error_outline, color: errorColor, size: 20),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                if (onRetry != null) ...[
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh_outlined, size: 16),
                    label: Text(retryLabel ?? 'Retry'),
                    style: TextButton.styleFrom(
                      foregroundColor: errorColor,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Error banner for top of screen
class ErrorBanner extends StatelessWidget {
  final String message;
  final ErrorSeverity severity;
  final VoidCallback? onRetry;
  final String? retryLabel;
  final VoidCallback? onDismiss;

  const ErrorBanner({
    super.key,
    required this.message,
    this.severity = ErrorSeverity.recoverable,
    this.onRetry,
    this.retryLabel,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final config = _getSeverityConfig(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: config.color.withValues(alpha: 0.1),
        border: Border(
          bottom: BorderSide(color: config.color.withValues(alpha: 0.3), width: 1),
        ),
      ),
      child: Row(
        children: [
          Icon(config.icon, color: config.color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: SaforaTypography.weightMedium,
              ),
            ),
          ),
          if (onRetry != null) ...[
            const SizedBox(width: 8),
            TextButton.icon(
              onPressed: onRetry,
              icon: Icon(config.retryIcon, size: 16),
              label: Text(retryLabel ?? config.retryLabel),
              style: TextButton.styleFrom(
                foregroundColor: config.color,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              ),
            ),
          ],
          if (onDismiss != null) ...[
            const SizedBox(width: 8),
            IconButton(
              onPressed: onDismiss,
              icon: Icon(Icons.close, color: config.color, size: 20),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ],
      ),
    );
  }

  _SeverityConfig _getSeverityConfig(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (severity) {
      case ErrorSeverity.critical:
        return _SeverityConfig(
          color: SaforaColors.emergencyRed,
          icon: Icons.error_outline,
          retryIcon: Icons.refresh_outlined,
          retryLabel: 'Retry',
          dismissLabel: 'Dismiss',
        );
      case ErrorSeverity.recoverable:
        return _SeverityConfig(
          color: colorScheme.primary,
          icon: Icons.wifi_off_outlined,
          retryIcon: Icons.refresh_outlined,
          retryLabel: 'Retry',
          dismissLabel: 'Dismiss',
        );
      case ErrorSeverity.warning:
        return _SeverityConfig(
          color: SaforaColors.warningAmber,
          icon: Icons.warning_amber_outlined,
          retryIcon: Icons.refresh_outlined,
          retryLabel: 'Retry',
          dismissLabel: 'Dismiss',
        );
      case ErrorSeverity.info:
        return _SeverityConfig(
          color: colorScheme.primary,
          icon: Icons.info_outline,
          retryIcon: Icons.arrow_back_outlined,
          retryLabel: 'Go Back',
          dismissLabel: 'Dismiss',
        );
    }
  }
}

/// Snackbar helper for showing errors
class ErrorSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    ErrorSeverity severity = ErrorSeverity.recoverable,
    VoidCallback? onRetry,
    String? retryLabel,
    Duration duration = const Duration(seconds: 4),
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final config = _getSeverityConfig(context, severity);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(config.icon, color: config.color, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onInverseSurface,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: colorScheme.inverseSurface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: duration,
        action: onRetry != null
            ? SnackBarAction(
                label: retryLabel ?? 'Retry',
                textColor: config.color,
                onPressed: onRetry,
              )
            : null,
      ),
    );
  }

  static _SeverityConfig _getSeverityConfig(BuildContext context, ErrorSeverity severity) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (severity) {
      case ErrorSeverity.critical:
        return _SeverityConfig(
          color: SaforaColors.emergencyRed,
          icon: Icons.error_outline,
          retryIcon: Icons.refresh_outlined,
          retryLabel: 'Retry',
          dismissLabel: 'Dismiss',
        );
      case ErrorSeverity.recoverable:
        return _SeverityConfig(
          color: colorScheme.primary,
          icon: Icons.wifi_off_outlined,
          retryIcon: Icons.refresh_outlined,
          retryLabel: 'Retry',
          dismissLabel: 'Dismiss',
        );
      case ErrorSeverity.warning:
        return _SeverityConfig(
          color: SaforaColors.warningAmber,
          icon: Icons.warning_amber_outlined,
          retryIcon: Icons.refresh_outlined,
          retryLabel: 'Retry',
          dismissLabel: 'Dismiss',
        );
      case ErrorSeverity.info:
        return _SeverityConfig(
          color: colorScheme.primary,
          icon: Icons.info_outline,
          retryIcon: Icons.arrow_back_outlined,
          retryLabel: 'Go Back',
          dismissLabel: 'Dismiss',
        );
    }
  }
}