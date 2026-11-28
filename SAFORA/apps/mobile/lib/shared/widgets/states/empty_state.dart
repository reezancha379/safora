/// Empty State Widget - Consistent empty states across the app
///
/// Based on design.md: "Every network-backed view must support loading,
/// empty, stale, offline, error, and success states."

import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';

/// Empty state types
enum EmptyStateType {
  /// No guides found
  noGuides,
  /// No search results
  noSearchResults,
  /// No alerts
  noAlerts,
  /// No SOS history
  noSosHistory,
  /// No downloaded content
  noDownloads,
  /// No internet connection
  noConnection,
  /// No location permission
  noLocationPermission,
  /// Generic empty
  generic,
}

/// Empty state widget with consistent styling
class EmptyState extends StatelessWidget {
  final EmptyStateType type;
  final String? customTitle;
  final String? customMessage;
  final IconData? customIcon;
  final Color? customIconColor;
  final Widget? action;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool showIllustration;

  const EmptyState({
    super.key,
    required this.type,
    this.customTitle,
    this.customMessage,
    this.customIcon,
    this.customIconColor,
    this.action,
    this.actionLabel,
    this.onAction,
    this.showIllustration = true,
  });

  /// Factory for no guides
  factory EmptyState.noGuides({
    Key? key,
    String? customMessage,
    Widget? action,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return EmptyState(
      key: key,
      type: EmptyStateType.noGuides,
      customMessage: customMessage,
      action: action,
      actionLabel: actionLabel ?? 'Browse Guides',
      onAction: onAction,
    );
  }

  /// Factory for no search results
  factory EmptyState.noSearchResults({
    Key? key,
    String? query,
    String? customMessage,
    Widget? action,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return EmptyState(
      key: key,
      type: EmptyStateType.noSearchResults,
      customMessage: customMessage ?? 'No guides found for "${query ?? ''}"',
      action: action,
      actionLabel: actionLabel ?? 'Clear Search',
      onAction: onAction,
    );
  }

  /// Factory for no alerts
  factory EmptyState.noAlerts({
    Key? key,
    String? customMessage,
  }) {
    return EmptyState(
      key: key,
      type: EmptyStateType.noAlerts,
      customMessage: customMessage,
    );
  }

  /// Factory for no SOS history
  factory EmptyState.noSosHistory({
    Key? key,
    String? customMessage,
  }) {
    return EmptyState(
      key: key,
      type: EmptyStateType.noSosHistory,
      customMessage: customMessage,
    );
  }

  /// Factory for no downloads
  factory EmptyState.noDownloads({
    Key? key,
    String? customMessage,
    Widget? action,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return EmptyState(
      key: key,
      type: EmptyStateType.noDownloads,
      customMessage: customMessage,
      action: action,
      actionLabel: actionLabel ?? 'Download Guides',
      onAction: onAction,
    );
  }

  /// Factory for no connection
  factory EmptyState.noConnection({
    Key? key,
    String? customMessage,
    Widget? action,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return EmptyState(
      key: key,
      type: EmptyStateType.noConnection,
      customMessage: customMessage,
      action: action,
      actionLabel: actionLabel ?? 'Retry',
      onAction: onAction,
    );
  }

  /// Factory for no location permission
  factory EmptyState.noLocationPermission({
    Key? key,
    String? customMessage,
    Widget? action,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return EmptyState(
      key: key,
      type: EmptyStateType.noLocationPermission,
      customMessage: customMessage,
      action: action,
      actionLabel: actionLabel ?? 'Enable Location',
      onAction: onAction,
    );
  }

  /// Factory for generic empty state
  factory EmptyState.generic({
    Key? key,
    required String title,
    required String message,
    IconData? icon,
    Color? iconColor,
    Widget? action,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return EmptyState(
      key: key,
      type: EmptyStateType.generic,
      customTitle: title,
      customMessage: message,
      customIcon: icon,
      customIconColor: iconColor,
      action: action,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final config = _getConfig(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Illustration/Icon
              if (showIllustration) ...[
                _buildIllustration(context, config),
                const SizedBox(height: 24),
              ],
              // Title
              Text(
                customTitle ?? config.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: SaforaTypography.weightSemiBold,
                  color: colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              // Message
              Text(
                customMessage ?? config.message,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              // Action
              if (action != null || onAction != null) ...[
                const SizedBox(height: 24),
                action ??
                    FilledButton.icon(
                      onPressed: onAction,
                      icon: Icon(config.actionIcon, size: 20),
                      label: Text(actionLabel ?? config.actionLabel),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        minimumSize: const Size(160, 48),
                      ),
                    ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIllustration(BuildContext context, _EmptyStateConfig config) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconColor = customIconColor ?? config.iconColor ?? colorScheme.primary;

    if (customIcon != null) {
      return Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(customIcon, size: 48, color: iconColor),
      );
    }

    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: iconColor.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(config.icon, size: 48, color: iconColor),
    );
  }

  _EmptyStateConfig _getConfig(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (type) {
      case EmptyStateType.noGuides:
        return _EmptyStateConfig(
          title: 'No Guides Available',
          message: 'Download guides to access them offline. Guides are organized by hazard type and region.',
          icon: Icons.menu_book_outlined,
          iconColor: colorScheme.primary,
          actionIcon: Icons.download_outlined,
          actionLabel: 'Browse Guides',
        );

      case EmptyStateType.noSearchResults:
        return _EmptyStateConfig(
          title: 'No Results Found',
          message: 'Try adjusting your search terms or browse by category.',
          icon: Icons.search_off_outlined,
          iconColor: colorScheme.onSurfaceVariant,
          actionIcon: Icons.clear_outlined,
          actionLabel: 'Clear Search',
        );

      case EmptyStateType.noAlerts:
        return _EmptyStateConfig(
          title: 'No Active Alerts',
          message: 'There are currently no emergency alerts for your area. Stay prepared!',
          icon: Icons.check_circle_outline,
          iconColor: SaforaColors.safeTeal,
          actionIcon: Icons.refresh_outlined,
          actionLabel: 'Refresh',
        );

      case EmptyStateType.noSosHistory:
        return _EmptyStateConfig(
          title: 'No SOS History',
          message: 'Your emergency alerts and SOS messages will appear here.',
          icon: Icons.history_outlined,
          iconColor: colorScheme.onSurfaceVariant,
          actionIcon: Icons.refresh_outlined,
          actionLabel: 'Refresh',
        );

      case EmptyStateType.noDownloads:
        return _EmptyStateConfig(
          title: 'No Offline Content',
          message: 'Download guides while online to access them during emergencies without internet.',
          icon: Icons.download_done_outlined,
          iconColor: colorScheme.primary,
          actionIcon: Icons.download_outlined,
          actionLabel: 'Download Guides',
        );

      case EmptyStateType.noConnection:
        return _EmptyStateConfig(
          title: 'No Internet Connection',
          message: 'You\'re currently offline. Cached content is still available. Some features require a connection.',
          icon: Icons.wifi_off_outlined,
          iconColor: SaforaColors.warningAmber,
          actionIcon: Icons.refresh_outlined,
          actionLabel: 'Retry Connection',
        );

      case EmptyStateType.noLocationPermission:
        return _EmptyStateConfig(
          title: 'Location Access Required',
          message: 'Enable location access to see nearby shelters, get local alerts, and share your location in emergencies.',
          icon: Icons.location_off_outlined,
          iconColor: SaforaColors.warningAmber,
          actionIcon: Icons.location_on_outlined,
          actionLabel: 'Enable Location',
        );

      case EmptyStateType.generic:
        return _EmptyStateConfig(
          title: customTitle ?? 'Nothing Here',
          message: customMessage ?? 'There\'s nothing to show at the moment.',
          icon: customIcon ?? Icons.inbox_outlined,
          iconColor: customIconColor ?? colorScheme.onSurfaceVariant,
          actionIcon: Icons.refresh_outlined,
          actionLabel: 'Refresh',
        );
    }
  }
}

/// Configuration for empty state types
class _EmptyStateConfig {
  final String title;
  final String message;
  final IconData icon;
  final Color? iconColor;
  final IconData actionIcon;
  final String actionLabel;

  const _EmptyStateConfig({
    required this.title,
    required this.message,
    required this.icon,
    this.iconColor,
    required this.actionIcon,
    required this.actionLabel,
  });
}

/// Empty state sliver for use in CustomScrollView
class EmptyStateSliver extends StatelessWidget {
  final EmptyStateType type;
  final String? customTitle;
  final String? customMessage;
  final Widget? action;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyStateSliver({
    super.key,
    required this.type,
    this.customTitle,
    this.customMessage,
    this.action,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: EmptyState(
        type: type,
        customTitle: customTitle,
        customMessage: customMessage,
        action: action,
        actionLabel: actionLabel,
        onAction: onAction,
      ),
    );
  }
}