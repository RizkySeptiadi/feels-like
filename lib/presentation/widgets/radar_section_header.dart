import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';

/// Section header displaying visible impact card count and active filter label.
class RadarSectionHeader extends StatelessWidget {
  const RadarSectionHeader({
    super.key,
    required this.count,
    required this.filterLabel,
  });

  final int count;
  final String filterLabel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          children: <Widget>[
            Expanded(
              child: Text(
                'Impact Radar ($count)',
                style: textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: constraints.maxWidth * 0.42,
              ),
              child: Text(
                'Showing: $filterLabel',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
              ),
            ),
          ],
        );
      },
    );
  }
}
