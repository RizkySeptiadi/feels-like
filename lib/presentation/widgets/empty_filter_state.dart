import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';

/// Clean Material 3 empty state shown when active filters yield zero cards.
class EmptyFilterState extends StatelessWidget {
  const EmptyFilterState({super.key, required this.onResetFilters});

  final VoidCallback onResetFilters;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: AppRadii.bentoCardBorder,
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.secondaryContainer,
            ),
            child: Icon(
              Icons.search_off_rounded,
              size: 26,
              color: colorScheme.onSecondaryContainer,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No matching weather impacts',
            style: textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Try another activity keyword or reset filters to view all Bandung briefings.',
            style: textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton.tonalIcon(
            key: const Key('reset-filters-button'),
            onPressed: onResetFilters,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Reset Filters'),
          ),
        ],
      ),
    );
  }
}
