import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/hero_forecast.dart';
import 'safe_atmospheric_image.dart';

/// Atmospheric Hero Verdict Card using Card + Stack + quick metric tiles.
class HeroVerdictCard extends StatelessWidget {
  const HeroVerdictCard({super.key, required this.forecast});

  final HeroForecast forecast;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final overlayColors =
        Theme.of(context).extension<AtmosphericOverlayColors>() ??
        AtmosphericOverlayColors.light;
    final tileBackground = colorScheme.brightness == Brightness.light
        ? colorScheme.surfaceContainerLowest.withValues(alpha: 0.92)
        : colorScheme.surfaceContainer.withValues(alpha: 0.94);

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadii.heroCardBorder,
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: SafeAtmosphericImage(
              assetPath: forecast.backdropAssetPath,
              fallbackIcon: Icons.wb_sunny_rounded,
              iconSize: 48,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    overlayColors.heroScrimTop,
                    overlayColors.heroScrimBottom,
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Flexible(
                      child: Text(
                        'FEELS LIKE',
                        style: textTheme.labelSmall?.copyWith(
                          color: overlayColors.onHeroScrimMuted,
                          letterSpacing: 0.8,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        borderRadius: AppRadii.pillBorder,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(
                            Icons.wb_sunny_rounded,
                            size: 13,
                            color: colorScheme.onSecondaryContainer,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            forecast.conditionLabel,
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSecondaryContainer,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          forecast.feelsLikeTemp,
                          style: textTheme.displayLarge?.copyWith(
                            color: overlayColors.onHeroScrim,
                          ),
                          maxLines: 1,
                        ),
                        Text(
                          'Actual ${forecast.actualTemp}',
                          style: textTheme.labelSmall?.copyWith(
                            color: overlayColors.onHeroScrimMuted,
                          ),
                          maxLines: 1,
                        ),
                      ],
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            forecast.headlineVerdict,
                            style: textTheme.titleMedium?.copyWith(
                              color: overlayColors.onHeroScrim,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            forecast.subVerdict,
                            style: textTheme.bodySmall?.copyWith(
                              color: overlayColors.onHeroScrimMuted,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: <Widget>[
                    for (var i = 0; i < forecast.quickMetrics.length; i++) ...[
                      if (i > 0) const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _QuickMetricTile(
                          metric: forecast.quickMetrics[i],
                          backgroundColor: tileBackground,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickMetricTile extends StatelessWidget {
  const _QuickMetricTile({required this.metric, required this.backgroundColor});

  final HeroQuickMetric metric;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final icon = switch (metric.kind) {
      HeroMetricKind.uvIndex => Icons.wb_sunny_rounded,
      HeroMetricKind.airQuality => Icons.air_rounded,
      HeroMetricKind.rainEta => Icons.water_drop_rounded,
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppRadii.metricTileBorder,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, size: 12, color: colorScheme.primary),
              const SizedBox(width: 3),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    metric.label,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    maxLines: 1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              metric.value,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
