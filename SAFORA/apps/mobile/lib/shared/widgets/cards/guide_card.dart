/// Guide Card - Display survival/first-aid guides in lists
///
/// Based on design.md specifications for Guides screen with
/// downloaded/offline badge, content version, and review date.

import 'package:flutter/material.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_typography.dart';

/// Guide category/hazard type
enum GuideCategory {
  all,
  flood,
  earthquake,
  fire,
  storm,
  heat,
  cold,
  landslide,
  tsunami,
  pandemic,
  firstAid,
  preparedness,
  navigation,
  communication,
}

/// Guide availability status
enum GuideAvailability {
  /// Downloaded and available offline
  offline,
  /// Available but needs download
  online,
  /// Currently downloading
  downloading,
  /// Download failed
  error,
}

/// Guide card for list display
class GuideCard extends StatelessWidget {
  final String id;
  final String title;
  final String? description;
  final GuideCategory category;
  final GuideAvailability availability;
  final String? version;
  final DateTime? reviewedAt;
  final String? language;
  final double? progress; // 0.0 to 1.0 for downloading
  final VoidCallback? onTap;
  final VoidCallback? onDownload;
  final VoidCallback? onDelete;
  final bool showActions;

  const GuideCard({
    super.key,
    required this.id,
    required this.title,
    this.description,
    this.category = GuideCategory.all,
    this.availability = GuideAvailability.online,
    this.version,
    this.reviewedAt,
    this.language,
    this.progress,
    this.onTap,
    this.onDownload,
    this.onDelete,
    this.showActions = true,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isOffline = availability == GuideAvailability.offline;
    final isDownloading = availability == GuideAvailability.downloading;
    final hasError = availability == GuideAvailability.error;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row: category badge + availability
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category badge
                  if (category != GuideCategory.all)
                    _CategoryBadge(category: category),
                  const SizedBox(width: 12),
                  // Title
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: SaforaTypography.weightSemiBold,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Availability badge
                  _AvailabilityBadge(
                    availability: availability,
                    progress: progress,
                  ),
                ],
              ),
              // Description
              if (description != null) ...[
                const SizedBox(height: 8),
                Text(
                  description!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              // Metadata row
              const SizedBox(height: 12),
              Row(
                children: [
                  // Language
                  if (language != null) ...[
                    _MetadataChip(
                      icon: Icons.language_outlined,
                      label: language!,
                      colorScheme: colorScheme,
                    ),
                    const SizedBox(width: 8),
                  ],
                  // Version
                  if (version != null) ...[
                    _MetadataChip(
                      icon: Icons.tag_outlined,
                      label: 'v$version',
                      colorScheme: colorScheme,
                    ),
                    const SizedBox(width: 8),
                  ],
                  // Review date
                  if (reviewedAt != null) ...[
                    _MetadataChip(
                      icon: Icons.verified_outlined,
                      label: 'Reviewed ${_formatDate(reviewedAt!)}',
                      colorScheme: colorScheme,
                    ),
                  ],
                ],
              ),
              // Actions
              if (showActions && !isOffline && !isDownloading) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (availability == GuideAvailability.online)
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onDownload,
                          icon: const Icon(Icons.download_outlined, size: 18),
                          label: const Text('Download'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            minimumSize: const Size(0, 40),
                          ),
                        ),
                      ),
                    if (availability == GuideAvailability.error && onDownload != null) ...[
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onDownload,
                          icon: const Icon(Icons.refresh_outlined, size: 18),
                          label: const Text('Retry'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: SaforaColors.warningAmber,
                            side: BorderSide(color: SaforaColors.warningAmber, width: 1.5),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            minimumSize: const Size(0, 40),
                          ),
                        ),
                      ),
                    ],
                    if (isOffline && onDelete != null) ...[
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: onDelete,
                        icon: Icon(Icons.delete_outline, color: colorScheme.onSurfaceVariant),
                        tooltip: 'Remove offline copy',
                        style: IconButton.styleFrom(
                          minimumSize: const Size(40, 40),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
              // Downloading progress
              if (isDownloading && progress != null) ...[
                const SizedBox(height: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Downloading...',
                          style: SaforaTypography.metadata.copyWith(
                            color: colorScheme.primary,
                          ),
                        ),
                        Text(
                          '${(progress! * 100).toInt()}%',
                          style: SaforaTypography.metadata.copyWith(
                            color: colorScheme.primary,
                            fontWeight: SaforaTypography.weightMedium,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: colorScheme.surfaceContainerHighest,
                      valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                      minHeight: 4,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final local = date.toLocal();
    return '${local.day}/${local.month}/${local.year}';
  }
}

/// Category badge widget
class _CategoryBadge extends StatelessWidget {
  final GuideCategory category;

  const _CategoryBadge({required this.category});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (icon, label, color) = _getCategoryInfo(category);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: SaforaTypography.weightMedium,
              color: color,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  (IconData, String, Color) _getCategoryInfo(GuideCategory category) {
    switch (category) {
      case GuideCategory.flood:
        return (Icons.water_drop_outlined, 'Flood', SaforaColors.warningAmber);
      case GuideCategory.earthquake:
        return (Icons.terrain_outlined, 'Earthquake', Colors.brown);
      case GuideCategory.fire:
        return (Icons.local_fire_department_outlined, 'Fire', SaforaColors.emergencyRed);
      case GuideCategory.storm:
        return (Icons.storm_outlined, 'Storm', Colors.indigo);
      case GuideCategory.heat:
        return (Icons.wb_sunny_outlined, 'Extreme Heat', Colors.deepOrange);
      case GuideCategory.cold:
        return (Icons.ac_unit_outlined, 'Extreme Cold', Colors.lightBlue);
      case GuideCategory.landslide:
        return (Icons.landscape_outlined, 'Landslide', Colors.brown.shade700);
      case GuideCategory.tsunami:
        return (Icons.tsunami_outlined, 'Tsunami', Colors.blue);
      case GuideCategory.pandemic:
        return (Icons.biotech_outlined, 'Pandemic', Colors.purple);
      case GuideCategory.firstAid:
        return (Icons.medical_services_outlined, 'First Aid', SaforaColors.safeTeal);
      case GuideCategory.preparedness:
        return (Icons.checklist_outlined, 'Preparedness', Colors.green);
      case GuideCategory.navigation:
        return (Icons.navigation_outlined, 'Navigation', Colors.teal);
      case GuideCategory.communication:
        return (Icons.communication_outlined, 'Communication', Colors.blue);
      case GuideCategory.all:
        return (Icons.apps_outlined, 'All', colorScheme.primary);
    }
  }
}

/// Availability badge widget
class _AvailabilityBadge extends StatelessWidget {
  final GuideAvailability availability;
  final double? progress;

  const _AvailabilityBadge({
    required this.availability,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    switch (availability) {
      case GuideAvailability.offline:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: SaforaColors.safeTeal.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: SaforaColors.safeTeal.withValues(alpha: 0.3), width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle_outlined, size: 12, color: SaforaColors.safeTeal),
              const SizedBox(width: 4),
              Text(
                'Offline',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: SaforaTypography.weightMedium,
                  color: SaforaColors.safeTeal,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        );

      case GuideAvailability.downloading:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colorScheme.primary.withValues(alpha: 0.3), width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 12,
                height: 12,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  value: progress,
                  valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                ),
              ),
              const SizedBox(width: 4),
              Text(
                'Downloading',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: SaforaTypography.weightMedium,
                  color: colorScheme.primary,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        );

      case GuideAvailability.error:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: SaforaColors.emergencyRed.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: SaforaColors.emergencyRed.withValues(alpha: 0.3), width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, size: 12, color: SaforaColors.emergencyRed),
              const SizedBox(width: 4),
              Text(
                'Error',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: SaforaTypography.weightMedium,
                  color: SaforaColors.emergencyRed,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        );

      case GuideAvailability.online:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: colorScheme.outlineVariant, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_outlined, size: 12, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
              Text(
                'Online',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: SaforaTypography.weightMedium,
                  color: colorScheme.onSurfaceVariant,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        );
    }
  }
}

/// Small metadata chip
class _MetadataChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final ColorScheme colorScheme;

  const _MetadataChip({
    required this.icon,
    required this.label,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            label,
            style: SaforaTypography.metadata.copyWith(
              fontSize: 10,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact guide card for horizontal lists
class GuideCardCompact extends StatelessWidget {
  final String id;
  final String title;
  final GuideCategory category;
  final GuideAvailability availability;
  final VoidCallback? onTap;

  const GuideCardCompact({
    super.key,
    required this.id,
    required this.title,
    this.category = GuideCategory.all,
    this.availability = GuideAvailability.online,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (icon, color) = _getCategoryInfo(category);

    return SizedBox(
      width: 160,
      child: Card(
        margin: const EdgeInsets.only(right: 12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Category icon
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 20, color: color),
                ),
                const SizedBox(height: 10),
                // Title
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: SaforaTypography.weightSemiBold,
                    color: colorScheme.onSurface,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                // Availability
                _AvailabilityBadge(availability: availability),
              ],
            ),
          ),
        ),
      ),
    );
  }

  (IconData, Color) _getCategoryInfo(GuideCategory category) {
    switch (category) {
      case GuideCategory.flood:
        return (Icons.water_drop_outlined, SaforaColors.warningAmber);
      case GuideCategory.earthquake:
        return (Icons.terrain_outlined, Colors.brown);
      case GuideCategory.fire:
        return (Icons.local_fire_department_outlined, SaforaColors.emergencyRed);
      case GuideCategory.storm:
        return (Icons.storm_outlined, Colors.indigo);
      case GuideCategory.heat:
        return (Icons.wb_sunny_outlined, Colors.deepOrange);
      case GuideCategory.cold:
        return (Icons.ac_unit_outlined, Colors.lightBlue);
      case GuideCategory.landslide:
        return (Icons.landscape_outlined, Colors.brown.shade700);
      case GuideCategory.tsunami:
        return (Icons.tsunami_outlined, Colors.blue);
      case GuideCategory.pandemic:
        return (Icons.biotech_outlined, Colors.purple);
      case GuideCategory.firstAid:
        return (Icons.medical_services_outlined, SaforaColors.safeTeal);
      case GuideCategory.preparedness:
        return (Icons.checklist_outlined, Colors.green);
      case GuideCategory.navigation:
        return (Icons.navigation_outlined, Colors.teal);
      case GuideCategory.communication:
        return (Icons.communication_outlined, Colors.blue);
      case GuideCategory.all:
        return (Icons.apps_outlined, colorScheme.primary);
    }
  }
}