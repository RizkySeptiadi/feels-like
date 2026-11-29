import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_spacing.dart';
import '../providers/impact_dashboard_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/category_filter_strip.dart';
import '../widgets/empty_filter_state.dart';
import '../widgets/feels_like_header.dart';
import '../widgets/hero_verdict_card.dart';
import '../widgets/impact_bento_card.dart';
import '../widgets/impact_search_bar.dart';
import '../widgets/radar_section_header.dart';

/// Single-screen Human-Impact Weather dashboard for FeelsLike.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(impactDashboardProvider);
    final notifier = ref.read(impactDashboardProvider.notifier);
    final themeMode = ref.watch(themeModeProvider);
    final filteredImpacts = state.filteredImpacts;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: <Widget>[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.md,
                AppSpacing.screenPadding,
                AppSpacing.sectionGap,
              ),
              sliver: SliverToBoxAdapter(
                child: FeelsLikeHeader(
                  location: state.heroForecast.location,
                  updatedLabel: state.heroForecast.updatedLabel,
                  pinnedCount: state.pinnedCount,
                  isPinnedFilterActive:
                      state.selectedFilter == ImpactFilter.pinned,
                  isDarkMode: themeMode == ThemeMode.dark,
                  onTogglePinnedQuickView: notifier.togglePinnedQuickView,
                  onToggleTheme: () =>
                      ref.read(themeModeProvider.notifier).toggleTheme(),
                ),
              ),
            ),
            SliverPadding(
              padding: AppSpacing.screenHorizontalPadding,
              sliver: SliverToBoxAdapter(
                child: HeroVerdictCard(forecast: state.heroForecast),
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.sectionGap),
            ),
            SliverPadding(
              padding: AppSpacing.screenHorizontalPadding,
              sliver: SliverToBoxAdapter(
                child: ImpactSearchBar(
                  query: state.searchQuery,
                  onQueryChanged: notifier.updateSearchQuery,
                  onClear: () => notifier.updateSearchQuery(''),
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.sectionGap),
            ),
            SliverToBoxAdapter(
              child: CategoryFilterStrip(
                selectedFilter: state.selectedFilter,
                onSelectFilter: notifier.selectFilter,
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.sectionGap,
                AppSpacing.screenPadding,
                AppSpacing.md,
              ),
              sliver: SliverToBoxAdapter(
                child: RadarSectionHeader(
                  count: filteredImpacts.length,
                  filterLabel: state.selectedFilter.label,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                0,
                AppSpacing.screenPadding,
                AppSpacing.xl,
              ),
              sliver: filteredImpacts.isEmpty
                  ? SliverToBoxAdapter(
                      child: EmptyFilterState(
                        onResetFilters: notifier.resetFilters,
                      ),
                    )
                  : SliverGrid.builder(
                      itemCount: filteredImpacts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: AppSpacing.gridSpacing,
                            mainAxisSpacing: AppSpacing.gridSpacing,
                            mainAxisExtent: AppSpacing.bentoCardMainAxisExtent,
                          ),
                      itemBuilder: (context, index) {
                        final card = filteredImpacts[index];
                        return ImpactBentoCard(
                          card: card,
                          isPinned: state.isPinned(card.id),
                          onTogglePin: () => notifier.togglePin(card.id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
