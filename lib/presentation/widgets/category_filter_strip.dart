import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';
import '../providers/impact_dashboard_provider.dart';

/// Horizontal scrolling ListView of Material 3 FilterChips.
class CategoryFilterStrip extends StatelessWidget {
  const CategoryFilterStrip({
    super.key,
    required this.selectedFilter,
    required this.onSelectFilter,
  });

  final ImpactFilter selectedFilter;
  final ValueChanged<ImpactFilter> onSelectFilter;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      height: 52.0,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: AppSpacing.screenHorizontalPadding,
        itemCount: ImpactFilter.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final filter = ImpactFilter.values[index];
          final isSelected = filter == selectedFilter;

          return FilterChip(
            key: Key('filter-chip-${filter.name}'),
            selected: isSelected,
            showCheckmark: false,
            avatar: filter == ImpactFilter.pinned
                ? Icon(
                    isSelected
                        ? Icons.push_pin_rounded
                        : Icons.push_pin_outlined,
                    size: 16,
                    color: isSelected
                        ? colorScheme.onPrimaryContainer
                        : colorScheme.primary,
                  )
                : null,
            label: Text(
              filter.label,
              style: textTheme.labelLarge?.copyWith(
                color: isSelected
                    ? colorScheme.onPrimaryContainer
                    : colorScheme.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            selectedColor: colorScheme.primaryContainer,
            backgroundColor: colorScheme.surfaceContainerLow,
            side: isSelected
                ? BorderSide.none
                : BorderSide(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
            shape: RoundedRectangleBorder(borderRadius: AppRadii.pillBorder),
            onSelected: (_) => onSelectFilter(filter),
          );
        },
      ),
    );
  }
}
