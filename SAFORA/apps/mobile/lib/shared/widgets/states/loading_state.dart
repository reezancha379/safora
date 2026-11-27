/// Loading State Widgets - Consistent loading indicators
///
/// Based on design.md: "Every network-backed view must support loading,
/// empty, stale, offline, error, and success states."

import 'package:flutter/material.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_typography.dart';

/// Loading indicator types
enum LoadingType {
  /// Full screen loading
  fullScreen,
  /// Inline loading in a list/card
  inline,
  /// Overlay on existing content
  overlay,
  /// Shimmer/skeleton loading
  skeleton,
  /// Pull to refresh
  pullToRefresh,
}

/// Loading state widget
class LoadingState extends StatelessWidget {
  final LoadingType type;
  final String? message;
  final String? subMessage;
  final Color? color;
  final double? size;
  final bool dismissible;

  const LoadingState({
    super.key,
    this.type = LoadingType.fullScreen,
    this.message,
    this.subMessage,
    this.color,
    this.size,
    this.dismissible = false,
  });

  /// Factory for full screen loading
  factory LoadingState.fullScreen({
    Key? key,
    String? message,
    String? subMessage,
    Color? color,
  }) {
    return LoadingState(
      key: key,
      type: LoadingType.fullScreen,
      message: message,
      subMessage: subMessage,
      color: color,
    );
  }

  /// Factory for inline loading
  factory LoadingState.inline({
    Key? key,
    String? message,
    Color? color,
    double? size,
  }) {
    return LoadingState(
      key: key,
      type: LoadingType.inline,
      message: message,
      color: color,
      size: size,
    );
  }

  /// Factory for overlay loading
  factory LoadingState.overlay({
    Key? key,
    String? message,
    Color? color,
  }) {
    return LoadingState(
      key: key,
      type: LoadingType.overlay,
      message: message,
      color: color,
    );
  }

  /// Factory for pull to refresh
  factory LoadingState.pullToRefresh({
    Key? key,
    Color? color,
  }) {
    return LoadingState(
      key: key,
      type: LoadingType.pullToRefresh,
      color: color,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final effectiveColor = color ?? colorScheme.primary;

    switch (type) {
      case LoadingType.fullScreen:
        return _buildFullScreen(context, effectiveColor);
      case LoadingType.inline:
        return _buildInline(context, effectiveColor);
      case LoadingType.overlay:
        return _buildOverlay(context, effectiveColor);
      case LoadingType.skeleton:
        return _buildSkeleton(context, effectiveColor);
      case LoadingType.pullToRefresh:
        return _buildPullToRefresh(context, effectiveColor);
    }
  }

  Widget _buildFullScreen(BuildContext context, Color color) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _CircularProgressIndicator(color: color, size: size ?? 48),
          if (message != null) ...[
            const SizedBox(height: 24),
            Text(
              message!,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: SaforaTypography.weightMedium,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          if (subMessage != null) ...[
            const SizedBox(height: 8),
            Text(
              subMessage!,
              style: SaforaTypography.metadata,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInline(BuildContext context, Color color) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _CircularProgressIndicator(color: color, size: size ?? 24),
            if (message != null) ...[
              const SizedBox(height: 12),
              Text(
                message!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildOverlay(BuildContext context, Color color) {
    return Container(
      color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.8),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainer,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).colorScheme.shadow.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _CircularProgressIndicator(color: color, size: 36),
              if (message != null) ...[
                const SizedBox(height: 16),
                Text(
                  message!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: SaforaTypography.weightMedium,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkeleton(BuildContext context, Color color) {
    return _SkeletonLoader(
      color: color.withValues(alpha: 0.1),
      highlightColor: color.withValues(alpha: 0.05),
    );
  }

  Widget _buildPullToRefresh(BuildContext context, Color color) {
    return SizedBox(
      height: 60,
      child: Center(
        child: _CircularProgressIndicator(color: color, size: 24),
      ),
    );
  }
}

/// Circular progress indicator with consistent styling
class _CircularProgressIndicator extends StatelessWidget {
  final Color color;
  final double size;
  final double strokeWidth;

  const _CircularProgressIndicator({
    required this.color,
    this.size = 24,
    this.strokeWidth = 3,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(color),
        backgroundColor: color.withValues(alpha: 0.1),
      ),
    );
  }
}

/// Linear progress indicator with consistent styling
class LinearProgress extends StatelessWidget {
  final double? value;
  final Color? color;
  final Color? backgroundColor;
  final double height;
  final BorderRadius? borderRadius;

  const LinearProgress({
    super.key,
    this.value,
    this.color,
    this.backgroundColor,
    this.height = 4,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(height / 2),
      child: LinearProgressIndicator(
        value: value,
        backgroundColor: backgroundColor ?? colorScheme.surfaceContainerHighest,
        valueColor: AlwaysStoppedAnimation<Color>(color ?? colorScheme.primary),
        minHeight: height,
      ),
    );
  }
}

/// Skeleton/shimmer loader for content placeholders
class _SkeletonLoader extends StatefulWidget {
  final Color color;
  final Color highlightColor;

  const _SkeletonLoader({
    required this.color,
    required this.highlightColor,
  });

  @override
  State<_SkeletonLoader> createState() => _SkeletonLoaderState();
}

class _SkeletonLoaderState extends State<_SkeletonLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                widget.color,
                Color.lerp(widget.color, widget.highlightColor, _animation.value)!,
                widget.color,
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
        );
      },
    );
  }
}

/// Skeleton widget for building skeleton screens
class Skeleton extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final Widget? child;

  const Skeleton({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.child,
  });

  /// Skeleton for text line
  factory Skeleton.text({
    Key? key,
    double? width,
    double height = 16,
    BorderRadius? borderRadius,
  }) {
    return Skeleton(
      key: key,
      width: width,
      height: height,
      borderRadius: borderRadius ?? BorderRadius.circular(4),
    );
  }

  /// Skeleton for circular avatar
  factory Skeleton.circle({
    Key? key,
    double size = 48,
  }) {
    return Skeleton(
      key: key,
      width: size,
      height: size,
      borderRadius: BorderRadius.circular(size / 2),
    );
  }

  /// Skeleton for rectangular card
  factory Skeleton.card({
    Key? key,
    double? width,
    double height = 120,
    BorderRadius? borderRadius,
  }) {
    return Skeleton(
      key: key,
      width: width,
      height: height,
      borderRadius: borderRadius ?? BorderRadius.circular(12),
    );
  }

  /// Skeleton for button
  factory Skeleton.button({
    Key? key,
    double width = 120,
    double height = 48,
    BorderRadius? borderRadius,
  }) {
    return Skeleton(
      key: key,
      width: width,
      height: height,
      borderRadius: borderRadius ?? BorderRadius.circular(10),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 1500),
      curve: Curves.easeInOut,
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: borderRadius,
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            colorScheme.surfaceContainerHighest,
            colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
            colorScheme.surfaceContainerHighest,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
      child: child,
    );
  }
}

/// Skeleton list item for guide cards
class GuideCardSkeleton extends StatelessWidget {
  const GuideCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category badge + title area
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Skeleton(width: 80, height: 24, borderRadius: BorderRadius.circular(16)),
                const SizedBox(width: 12),
                Expanded(
                  child: Skeleton(width: double.infinity, height: 24),
                ),
                const SizedBox(width: 8),
                Skeleton(width: 70, height: 24, borderRadius: BorderRadius.circular(16)),
              ],
            ),
            const SizedBox(height: 12),
            // Description
            Skeleton(width: double.infinity, height: 16),
            const SizedBox(height: 8),
            Skeleton(width: 200, height: 16),
            const SizedBox(height: 16),
            // Metadata row
            Row(
              children: [
                Skeleton(width: 80, height: 20, borderRadius: BorderRadius.circular(12)),
                const SizedBox(width: 8),
                Skeleton(width: 60, height: 20, borderRadius: BorderRadius.circular(12)),
                const SizedBox(width: 8),
                Skeleton(width: 120, height: 20, borderRadius: BorderRadius.circular(12)),
              ],
            ),
            const SizedBox(height: 16),
            // Action button
            Skeleton.button(),
          ],
        ),
      ),
    );
  }
}

/// Skeleton for alert card
class AlertCardSkeleton extends StatelessWidget {
  const AlertCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header badges
            Row(
              children: [
                Skeleton(width: 100, height: 24, borderRadius: BorderRadius.circular(16)),
                const Spacer(),
                Skeleton(width: 80, height: 20, borderRadius: BorderRadius.circular(12)),
              ],
            ),
            const SizedBox(height: 16),
            // Title
            Skeleton(width: double.infinity, height: 24),
            const SizedBox(height: 12),
            // Message
            Skeleton(width: double.infinity, height: 16),
            const SizedBox(height: 8),
            Skeleton(width: 250, height: 16),
            const SizedBox(height: 16),
            // Timestamps
            Row(
              children: [
                Skeleton(width: 140, height: 14),
                const SizedBox(width: 16),
                Skeleton(width: 140, height: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Loading overlay wrapper for existing content
class LoadingOverlay extends StatelessWidget {
  final Widget child;
  final bool isLoading;
  final String? loadingMessage;
  final Color? loadingColor;
  final LoadingType overlayType;

  const LoadingOverlay({
    super.key,
    required this.child,
    required this.isLoading,
    this.loadingMessage,
    this.loadingColor,
    this.overlayType = LoadingType.overlay,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          LoadingState(
            type: overlayType,
            message: loadingMessage,
            color: loadingColor,
          ),
      ],
    );
  }
}