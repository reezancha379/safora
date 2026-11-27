/// Status Card - Connectivity, sync status, and system status display
///
/// Based on design.md specifications for Home screen connectivity badge,
/// last sync status, and downloaded content status.

import 'package:flutter/material.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_typography.dart';

/// Connectivity status
enum ConnectivityStatus {
  /// Fully online with active connection
  online,
  /// Offline - no internet connection
  offline,
  /// Online but sync pending
  syncPending,
  /// Online but degraded (slow/unreliable)
  degraded,
  /// Unknown state
  unknown,
}

/// Sync status
enum SyncStatus {
  /// Never synced
  never,
  /// Sync in progress
  syncing,
  /// Last sync successful
  synced,
  /// Sync failed
  failed,
  /// Sync scheduled
  scheduled,
}

/// Connectivity badge widget for status bar / header
class ConnectivityBadge extends StatelessWidget {
  final ConnectivityStatus status;
  final bool showLabel;
  final bool compact;
  final VoidCallback? onTap;
  final String? customLabel;

  const ConnectivityBadge({
    super.key,
    required this.status,
    this.showLabel = true,
    this.compact = false,
    this.onTap,
    this.customLabel,
  });

  /// Factory for online status
  factory ConnectivityBadge.online({
    Key? key,
    bool showLabel = true,
    bool compact = false,
    VoidCallback? onTap,
  }) {
    return ConnectivityBadge(
      key: key,
      status: ConnectivityStatus.online,
      showLabel: showLabel,
      compact: compact,
      onTap: onTap,
    );
  }

  /// Factory for offline status
  factory ConnectivityBadge.offline({
    Key? key,
    bool showLabel = true,
    bool compact = false,
    VoidCallback? onTap,
  }) {
    return ConnectivityBadge(
      key: key,
      status: ConnectivityStatus.offline,
      showLabel: showLabel,
      compact: compact,
      onTap: onTap,
    );
  }

  /// Factory for sync pending status
  factory ConnectivityBadge.syncPending({
    Key? key,
    bool showLabel = true,
    bool compact = false,
    VoidCallback? onTap,
  }) {
    return ConnectivityBadge(
      key: key,
      status: ConnectivityStatus.syncPending,
      showLabel: showLabel,
      compact: compact,
      onTap: onTap,
    );
  }

  /// Factory for degraded status
  factory ConnectivityBadge.degraded({
    Key? key,
    bool showLabel = true,
    bool compact = false,
    VoidCallback? onTap,
  }) {
    return ConnectivityBadge(
      key: key,
      status: ConnectivityStatus.degraded,
      showLabel: showLabel,
      compact: compact,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (bgColor, fgColor, icon, label) = _getStatusInfo(context);

    final badge = Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(compact ? 12 : 16),
        border: Border.all(
          color: fgColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: compact ? 12 : 14, color: fgColor),
          if (showLabel) ...[
            const SizedBox(width: 4),
            Text(
              customLabel ?? label,
              style: TextStyle(
                fontSize: compact ? 10 : 11,
                fontWeight: SaforaTypography.weightSemiBold,
                color: fgColor,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ],
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(compact ? 12 : 16),
        child: Padding(
          padding: EdgeInsets.all(compact ? 2 : 4),
          child: badge,
        ),
      );
    }

    return badge;
  }

  (Color, Color, IconData, String) _getStatusInfo(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (status) {
      case ConnectivityStatus.online:
        return (
          SaforaColors.safeTeal.withValues(alpha: 0.15),
          SaforaColors.safeTeal,
          Icons.wifi_outlined,
          'Online',
        );
      case ConnectivityStatus.offline:
        return (
          SaforaColors.warningAmber.withValues(alpha: 0.15),
          SaforaColors.warningAmber,
          Icons.wifi_off_outlined,
          'Offline',
        );
      case ConnectivityStatus.syncPending:
        return (
          colorScheme.primary.withValues(alpha: 0.15),
          colorScheme.primary,
          Icons.sync_outlined,
          'Sync Pending',
        );
      case ConnectivityStatus.degraded:
        return (
          SaforaColors.warningAmber.withValues(alpha: 0.15),
          SaforaColors.warningAmber,
          Icons.wifi_tethering_outlined,
          'Degraded',
        );
      case ConnectivityStatus.unknown:
        return (
          colorScheme.surfaceContainerHighest,
          colorScheme.onSurfaceVariant,
          Icons.help_outline,
          'Unknown',
        );
    }
  }
}

/// Detailed connectivity status card for home screen
class ConnectivityStatusCard extends StatelessWidget {
  final ConnectivityStatus status;
  final SyncStatus syncStatus;
  final DateTime? lastSyncAt;
  final int? downloadedGuidesCount;
  final int? pendingSyncCount;
  final VoidCallback? onSyncTap;
  final VoidCallback? onDownloadTap;

  const ConnectivityStatusCard({
    super.key,
    required this.status,
    this.syncStatus = SyncStatus.never,
    this.lastSyncAt,
    this.downloadedGuidesCount,
    this.pendingSyncCount,
    this.onSyncTap,
    this.onDownloadTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isOnline = status == ConnectivityStatus.online || status == ConnectivityStatus.degraded;

    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                ConnectivityBadge(
                  status: status,
                  showLabel: true,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getStatusTitle(status),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: SaforaTypography.weightSemiBold,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        _getStatusSubtitle(status, isOnline),
                        style: SaforaTypography.metadata.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // Sync status
            if (syncStatus != SyncStatus.never) ...[
              const SizedBox(height: 16),
              _SyncStatusRow(
                syncStatus: syncStatus,
                lastSyncAt: lastSyncAt,
                pendingCount: pendingSyncCount,
                onTap: onSyncTap,
              ),
            ],
            // Downloaded content status
            if (downloadedGuidesCount != null && downloadedGuidesCount! > 0) ...[
              const SizedBox(height: 12),
              _DownloadedContentRow(
                count: downloadedGuidesCount!,
                onTap: onDownloadTap,
              ),
            ],
            // Action buttons for offline state
            if (!isOnline && onSyncTap != null) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onSyncTap,
                  icon: const Icon(Icons.sync_outlined, size: 18),
                  label: const Text('Retry Connection'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _getStatusTitle(ConnectivityStatus status) {
    switch (status) {
      case ConnectivityStatus.online:
        return 'Connected';
      case ConnectivityStatus.offline:
        return 'Offline Mode';
      case ConnectivityStatus.syncPending:
        return 'Sync Pending';
      case ConnectivityStatus.degraded:
        return 'Limited Connection';
      case ConnectivityStatus.unknown:
        return 'Connection Unknown';
    }
  }

  String _getStatusSubtitle(ConnectivityStatus status, bool isOnline) {
    switch (status) {
      case ConnectivityStatus.online:
        return 'All features available. Real-time alerts active.';
      case ConnectivityStatus.offline:
        return 'Using cached guides. Sync when connection returns.';
      case ConnectivityStatus.syncPending:
        return 'Changes will sync when connection is stable.';
      case ConnectivityStatus.degraded:
        return 'Slow connection. Some features may be limited.';
      case ConnectivityStatus.unknown:
        return 'Checking connection status...';
    }
  }
}

/// Sync status row
class _SyncStatusRow extends StatelessWidget {
  final SyncStatus syncStatus;
  final DateTime? lastSyncAt;
  final int? pendingCount;
  final VoidCallback? onTap;

  const _SyncStatusRow({
    required this.syncStatus,
    this.lastSyncAt,
    this.pendingCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (icon, color, label) = _getSyncInfo(syncStatus, colorScheme);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: SaforaTypography.weightMedium,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  if (lastSyncAt != null)
                    Text(
                      'Last synced: ${_formatDateTime(lastSyncAt!)}',
                      style: SaforaTypography.metadata,
                    ),
                  if (pendingCount != null && pendingCount! > 0)
                    Text(
                      '$pendingCount item${pendingCount == 1 ? '' : 's'} pending sync',
                      style: SaforaTypography.metadata.copyWith(
                        color: SaforaColors.warningAmber,
                        fontWeight: SaforaTypography.weightMedium,
                      ),
                    ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  (IconData, Color, String) _getSyncInfo(SyncStatus status, ColorScheme colorScheme) {
    switch (status) {
      case SyncStatus.never:
        return (Icons.cloud_off_outlined, colorScheme.onSurfaceVariant, 'Never Synced');
      case SyncStatus.syncing:
        return (Icons.sync_outlined, colorScheme.primary, 'Syncing...');
      case SyncStatus.synced:
        return (Icons.cloud_done_outlined, SaforaColors.safeTeal, 'Synced');
      case SyncStatus.failed:
        return (Icons.cloud_off_outlined, SaforaColors.emergencyRed, 'Sync Failed');
      case SyncStatus.scheduled:
        return (Icons.schedule_outlined, SaforaColors.warningAmber, 'Sync Scheduled');
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final local = dateTime.toLocal();
    final now = DateTime.now().toLocal();
    final difference = now.difference(local);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${local.day}/${local.month}/${local.year}';
    }
  }
}

/// Downloaded content row
class _DownloadedContentRow extends StatelessWidget {
  final int count;
  final VoidCallback? onTap;

  const _DownloadedContentRow({
    required this.count,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: SaforaColors.safeTeal.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.download_done_outlined, size: 18, color: SaforaColors.safeTeal),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Offline Ready',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: SaforaTypography.weightMedium,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    '$count guide${count == 1 ? '' : 's'} available offline',
                    style: SaforaTypography.metadata,
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

/// System status card for app health
class SystemStatusCard extends StatelessWidget {
  final bool locationEnabled;
  final bool notificationsEnabled;
  final bool backgroundSyncEnabled;
  final String? appVersion;
  final VoidCallback? onLocationTap;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onBackgroundSyncTap;

  const SystemStatusCard({
    super.key,
    required this.locationEnabled,
    required this.notificationsEnabled,
    required this.backgroundSyncEnabled,
    this.appVersion,
    this.onLocationTap,
    this.onNotificationsTap,
    this.onBackgroundSyncTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'System Status',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: SaforaTypography.weightSemiBold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 16),
            _StatusRow(
              icon: Icons.location_on_outlined,
              label: 'Location Access',
              value: locationEnabled ? 'Enabled' : 'Disabled',
              valueColor: locationEnabled ? SaforaColors.safeTeal : SaforaColors.warningAmber,
              onTap: onLocationTap,
            ),
            _StatusRow(
              icon: Icons.notifications_outlined,
              label: 'Notifications',
              value: notificationsEnabled ? 'Enabled' : 'Disabled',
              valueColor: notificationsEnabled ? SaforaColors.safeTeal : SaforaColors.warningAmber,
              onTap: onNotificationsTap,
            ),
            _StatusRow(
              icon: Icons.sync_outlined,
              label: 'Background Sync',
              value: backgroundSyncEnabled ? 'Enabled' : 'Disabled',
              valueColor: backgroundSyncEnabled ? SaforaColors.safeTeal : SaforaColors.warningAmber,
              onTap: onBackgroundSyncTap,
            ),
            if (appVersion != null) ...[
              const Divider(height: 24),
              Row(
                children: [
                  Icon(Icons.info_outline, size: 18, color: colorScheme.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Text(
                    'App Version',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    appVersion!,
                    style: SaforaTypography.metadata.copyWith(
                      fontFamily: SaforaTypography.fontFamilyMono,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Generic status row
class _StatusRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color valueColor;
  final VoidCallback? onTap;

  const _StatusRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.valueColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        child: Row(
          children: [
            Icon(icon, size: 20, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: valueColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: SaforaTypography.weightSemiBold,
                  color: valueColor,
                  letterSpacing: 0.3,
                ),
              ),
            ),
            if (onTap != null) ...[
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant, size: 20),
            ],
          ],
        ),
      ),
    );
  }
}