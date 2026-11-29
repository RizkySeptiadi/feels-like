import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/impact_card_entity.dart';

/// Compact Google M3 semantic status badge (`OPTIMAL`, `CAUTION`, `HIGH`, `INFO`).
class ImpactStatusBadge extends StatelessWidget {
  const ImpactStatusBadge({super.key, required this.level});

  final ImpactLevel level;

  @override
  Widget build(BuildContext context) {
    final statusColors =
        Theme.of(context).extension<ImpactStatusColors>() ??
        ImpactStatusColors.light;

    final (StatusTone tone, IconData icon) = switch (level) {
      ImpactLevel.optimal => (statusColors.optimal, Icons.check_circle_rounded),
      ImpactLevel.caution => (statusColors.caution, Icons.schedule_rounded),
      ImpactLevel.highImpact => (
        statusColors.highImpact,
        Icons.warning_rounded,
      ),
      ImpactLevel.info => (statusColors.info, Icons.info_rounded),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: tone.container,
        borderRadius: AppRadii.pillBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 12, color: tone.onContainer),
          const SizedBox(width: AppSpacing.xs),
          Text(
            level.badgeLabel,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: tone.onContainer,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
