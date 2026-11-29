import 'package:flutter/material.dart';

import '../../core/constants/app_spacing.dart';

/// Top bar displaying FeelsLike branding, location context, pinned counter, and theme toggle.
class FeelsLikeHeader extends StatelessWidget {
  const FeelsLikeHeader({
    super.key,
    required this.location,
    required this.updatedLabel,
    required this.pinnedCount,
    required this.isPinnedFilterActive,
    required this.isDarkMode,
    required this.onTogglePinnedQuickView,
    required this.onToggleTheme,
  });

  final String location;
  final String updatedLabel;
  final int pinnedCount;
  final bool isPinnedFilterActive;
  final bool isDarkMode;
  final VoidCallback onTogglePinnedQuickView;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'FeelsLike',
                style: textTheme.headlineSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Row(
                children: <Widget>[
                  Icon(
                    Icons.location_on_rounded,
                    size: 14,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Flexible(
                    child: Text(
                      '$location · $updatedLabel',
                      style: textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Semantics(
          button: true,
          label: 'Filter pinned alerts ($pinnedCount)',
          child: InkWell(
            key: const Key('header-pinned-counter'),
            onTap: onTogglePinnedQuickView,
            borderRadius: AppRadii.pillBorder,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minWidth: AppSpacing.minTouchTarget,
                minHeight: AppSpacing.minTouchTarget,
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: isPinnedFilterActive
                        ? colorScheme.primaryContainer
                        : colorScheme.surfaceContainerLow,
                    borderRadius: AppRadii.pillBorder,
                    border: Border.all(
                      color: isPinnedFilterActive
                          ? colorScheme.primary.withValues(alpha: 0.4)
                          : colorScheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        isPinnedFilterActive
                            ? Icons.push_pin_rounded
                            : Icons.push_pin_outlined,
                        size: 16,
                        color: isPinnedFilterActive
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '$pinnedCount',
                        style: textTheme.labelLarge?.copyWith(
                          color: isPinnedFilterActive
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        IconButton.filledTonal(
          key: const Key('theme-toggle-button'),
          onPressed: onToggleTheme,
          tooltip: isDarkMode ? 'Switch to light mode' : 'Switch to dark mode',
          style: IconButton.styleFrom(
            backgroundColor: colorScheme.surfaceContainerLow,
            foregroundColor: colorScheme.onSurface,
            minimumSize: const Size(
              AppSpacing.minTouchTarget,
              AppSpacing.minTouchTarget,
            ),
          ),
          icon: Icon(
            isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            size: 20,
          ),
        ),
      ],
    );
  }
}
