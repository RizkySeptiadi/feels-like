import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/impact_card_entity.dart';
import 'impact_status_badge.dart';
import 'safe_atmospheric_image.dart';

/// 2-column Bento Impact Card with Stack header, pin button, and verdict body.
class ImpactBentoCard extends StatelessWidget {
  const ImpactBentoCard({
    super.key,
    required this.card,
    required this.isPinned,
    required this.onTogglePin,
  });

  final ImpactCardEntity card;
  final bool isPinned;
  final VoidCallback onTogglePin;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final overlayColors =
        Theme.of(context).extension<AtmosphericOverlayColors>() ??
        AtmosphericOverlayColors.light;

    return Card(
      key: Key('impact-card-${card.id}'),
      elevation: 0,
      color: colorScheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadii.bentoCardBorder,
        side: BorderSide(
          color: isPinned
              ? colorScheme.primary.withValues(alpha: 0.45)
              : colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            height: AppSpacing.bentoImageHeight,
            width: double.infinity,
            child: Stack(
              children: <Widget>[
                Positioned.fill(
                  child: SafeAtmosphericImage(
                    assetPath: card.imageAssetPath,
                    fallbackIcon: _fallbackIconForCategory(card.category),
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          overlayColors.cardScrimTop,
                          overlayColors.cardScrimBottom,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: AppSpacing.sm,
                  left: AppSpacing.sm,
                  child: ImpactStatusBadge(level: card.level),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                    key: Key('pin-button-${card.id}'),
                    onPressed: onTogglePin,
                    tooltip: isPinned ? 'Unpin alert' : 'Pin alert',
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: AppSpacing.minTouchTarget,
                      minHeight: AppSpacing.minTouchTarget,
                    ),
                    icon: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isPinned
                            ? colorScheme.primaryContainer
                            : colorScheme.surface.withValues(alpha: 0.90),
                      ),
                      child: Icon(
                        isPinned
                            ? Icons.push_pin_rounded
                            : Icons.push_pin_outlined,
                        size: 16,
                        color: isPinned
                            ? colorScheme.primary
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    card.title,
                    style: textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      card.verdict,
                      style: textTheme.bodyMedium,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final timeWidget = Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(
                            Icons.schedule_rounded,
                            size: 13,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Flexible(
                            child: Text(
                              card.timeWindow,
                              style: textTheme.labelSmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      );

                      final metricBadge = Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          borderRadius: AppRadii.pillBorder,
                        ),
                        child: Text(
                          card.metricPill,
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      );

                      if (constraints.maxWidth < 145) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            metricBadge,
                            const SizedBox(height: AppSpacing.xs),
                            Row(
                              children: <Widget>[Expanded(child: timeWidget)],
                            ),
                          ],
                        );
                      }

                      return Row(
                        children: <Widget>[
                          Expanded(child: timeWidget),
                          const SizedBox(width: AppSpacing.xs),
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: constraints.maxWidth * 0.48,
                            ),
                            child: metricBadge,
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _fallbackIconForCategory(ImpactCategory category) {
    return switch (category) {
      ImpactCategory.riding => Icons.two_wheeler_rounded,
      ImpactCategory.running => Icons.directions_run_rounded,
      ImpactCategory.commute => Icons.commute_rounded,
      ImpactCategory.outdoor => Icons.park_rounded,
    };
  }
}
