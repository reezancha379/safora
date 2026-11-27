/// Alert Card - Display emergency alerts with source and timestamp
///
/// Based on design.md specifications for Home screen alert card with
/// source, timestamp, and geographic scope.

import 'package:flutter/material.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_typography.dart';

/// Alert severity levels
enum AlertSeverity {
  /// Immediate danger - red
  emergency,
  /// Warning - amber
  warning,
  /// Advisory - blue
  advisory,
  /// Information - teal
  info,
}

/// Alert source types
enum AlertSource {
  /// Official government/meteorological agency
  official,
  /// Community reported
  community,
  /// System generated
  system,
}

/// Alert card for displaying emergency alerts
class AlertCard extends StatelessWidget {
  final String title;
  final String message;
  final AlertSeverity severity;
  final AlertSource source;
  final DateTime issuedAt;
  final DateTime? expiresAt;
  final String? geographicScope;
  final String? sourceName;
  final String? sourceUrl;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;
  final bool dismissible;

  const AlertCard({
    super.key,
    required this.title,
    required this.message,
    required this.severity,
    required this.source,
    required this.issuedAt,
    this.expiresAt,
    this.geographicScope,
    this.sourceName,
    this.sourceUrl,
    this.onTap,
    this.onDismiss,
    this.dismissible = false,
  });

  /// Factory for official weather alert
  factory AlertCard.weather({
    Key? key,
    required String title,
    required String message,
    required AlertSeverity severity,
    required DateTime issuedAt,
    DateTime? expiresAt,
    String? geographicScope,
    required String sourceName,
    String? sourceUrl,
    VoidCallback? onTap,
    VoidCallback? onDismiss,
  }) {
    return AlertCard(
      key: key,
      title: title,
      message: message,
      severity: severity,
      source: AlertSource.official,
      issuedAt: issuedAt,
      expiresAt: expiresAt,
      geographicScope: geographicScope,
      sourceName: sourceName,
      sourceUrl: sourceUrl,
      onTap: onTap,
      onDismiss: onDismiss,
    );
  }

  /// Factory for community report
  factory AlertCard.community({
    Key? key,
    required String title,
    required String message,
    required DateTime issuedAt,
    String? geographicScope,
    String? sourceName,
    VoidCallback? onTap,
    VoidCallback? onDismiss,
  }) {
    return AlertCard(
      key: key,
      title: title,
      message: message,
      severity: AlertSeverity.warning,
      source: AlertSource.community,
      issuedAt: issuedAt,
      geographicScope: geographicScope,
      sourceName: sourceName,
      onTap: onTap,
      onDismiss: onDismiss,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final severityColor = _getSeverityColor(severity, colorScheme);
    final severityIcon = _getSeverityIcon(severity);
    final sourceIcon = _getSourceIcon(source);
    final sourceLabel = _getSourceLabel(source);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: severity == AlertSeverity.emergency ? 3 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: severityColor.withValues(alpha: 0.3),
          width: severity == AlertSeverity.emergency ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with severity badge and source
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Severity indicator
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: severityColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: severityColor, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(severityIcon, size: 14, color: severityColor),
                        const SizedBox(width: 4),
                        Text(
                          _getSeverityLabel(severity),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: SaforaTypography.weightSemiBold,
                            color: severityColor,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Source indicator
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(sourceIcon, size: 13, color: colorScheme.onSurfaceVariant),
                        const SizedBox(width: 4),
                        Text(
                          sourceLabel,
                          style: SaforaTypography.metadata.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Title
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: SaforaTypography.weightSemiBold,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              // Message
              Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              // Geographic scope
              if (geographicScope != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 13,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        geographicScope!,
                        style: SaforaTypography.metadata.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              // Timestamps
              const SizedBox(height: 12),
              Row(
                children: [
                  // Issued time
                  Icon(
                    Icons.access_time_outlined,
                    size: 13,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Issued: ${_formatDateTime(issuedAt)}',
                    style: SaforaTypography.metadata,
                  ),
                  const SizedBox(width: 16),
                  // Expiry time
                  if (expiresAt != null) ...[
                    Icon(
                      Icons.schedule_outlined,
                      size: 13,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Expires: ${_formatDateTime(expiresAt!)}',
                      style: SaforaTypography.metadata,
                    ),
                  ],
                ],
              ),
              // Source name
              if (sourceName != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      source == AlertSource.official ? Icons.verified_outlined : Icons.person_outline,
                      size: 13,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Source: $sourceName',
                        style: SaforaTypography.metadata,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
              // Dismiss button
              if (dismissible && onDismiss != null) ...[
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: onDismiss,
                    icon: const Icon(Icons.close, size: 16),
                    label: const Text('Dismiss'),
                    style: TextButton.styleFrom(
                      foregroundColor: colorScheme.onSurfaceVariant,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getSeverityColor(AlertSeverity severity, ColorScheme colorScheme) {
    switch (severity) {
      case AlertSeverity.emergency:
        return SaforaColors.emergencyRed;
      case AlertSeverity.warning:
        return SaforaColors.warningAmber;
      case AlertSeverity.advisory:
        return colorScheme.primary;
      case AlertSeverity.info:
        return SaforaColors.safeTeal;
    }
  }

  IconData _getSeverityIcon(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.emergency:
        return Icons.warning_amber_rounded;
      case AlertSeverity.warning:
        return Icons.warning_outlined;
      case AlertSeverity.advisory:
        return Icons.info_outline;
      case AlertSeverity.info:
        return Icons.check_circle_outline;
    }
  }

  IconData _getSourceIcon(AlertSource source) {
    switch (source) {
      case AlertSource.official:
        return Icons.verified_outlined;
      case AlertSource.community:
        return Icons.person_outline;
      case AlertSource.system:
        return Icons.computer_outlined;
    }
  }

  String _getSourceLabel(AlertSource source) {
    switch (source) {
      case AlertSource.official:
        return 'Official';
      case AlertSource.community:
        return 'Community';
      case AlertSource.system:
        return 'System';
    }
  }

  String _getSeverityLabel(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.emergency:
        return 'EMERGENCY';
      case AlertSeverity.warning:
        return 'WARNING';
      case AlertSeverity.advisory:
        return 'ADVISORY';
      case AlertSeverity.info:
        return 'INFO';
    }
  }

  String _formatDateTime(DateTime dateTime) {
    // Format as local time with timezone
    final local = dateTime.toLocal();
    return '${local.day}/${local.month}/${local.year} ${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
  }
}

/// Compact alert banner for top of screen
class AlertBanner extends StatelessWidget {
  final String message;
  final AlertSeverity severity;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;
  final bool dismissible;

  const AlertBanner({
    super.key,
    required this.message,
    required this.severity,
    this.onTap,
    this.onDismiss,
    this.dismissible = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final severityColor = _getSeverityColor(severity, colorScheme);
    final severityIcon = _getSeverityIcon(severity);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: severityColor.withValues(alpha: 0.1),
        border: Border(
          bottom: BorderSide(color: severityColor.withValues(alpha: 0.3), width: 1),
        ),
      ),
      child: Row(
        children: [
          Icon(severityIcon, color: severityColor, size: 20),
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
          if (dismissible && onDismiss != null)
            IconButton(
              onPressed: onDismiss,
              icon: Icon(Icons.close, color: severityColor, size: 20),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              tooltip: 'Dismiss',
            ),
        ],
      ),
    );
  }

  Color _getSeverityColor(AlertSeverity severity, ColorScheme colorScheme) {
    switch (severity) {
      case AlertSeverity.emergency:
        return SaforaColors.emergencyRed;
      case AlertSeverity.warning:
        return SaforaColors.warningAmber;
      case AlertSeverity.advisory:
        return colorScheme.primary;
      case AlertSeverity.info:
        return SaforaColors.safeTeal;
    }
  }

  IconData _getSeverityIcon(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.emergency:
        return Icons.warning_amber_rounded;
      case AlertSeverity.warning:
        return Icons.warning_outlined;
      case AlertSeverity.advisory:
        return Icons.info_outline;
      case AlertSeverity.info:
        return Icons.check_circle_outline;
    }
  }
}