import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/weather_impact_repository_impl.dart';
import '../../domain/entities/hero_forecast.dart';
import '../../domain/entities/impact_card_entity.dart';
import '../../domain/repositories/weather_impact_repository.dart';

/// Filter options shown in the horizontal category strip and header quick-pin.
enum ImpactFilter {
  all('All'),
  riding('Riding'),
  running('Running'),
  commute('Commute'),
  outdoor('Outdoor'),
  pinned('Pinned');

  const ImpactFilter(this.label);
  final String label;
}

/// Provides the weather impact repository implementation.
final weatherImpactRepositoryProvider = Provider<WeatherImpactRepository>(
  (ref) => const WeatherImpactRepositoryImpl(),
);

/// Immutable state driving the single-screen FeelsLike dashboard.
@immutable
class ImpactDashboardState {
  const ImpactDashboardState({
    required this.heroForecast,
    required this.allImpacts,
    required this.searchQuery,
    required this.selectedFilter,
    required this.pinnedIds,
  });

  final HeroForecast heroForecast;
  final List<ImpactCardEntity> allImpacts;
  final String searchQuery;
  final ImpactFilter selectedFilter;
  final Set<String> pinnedIds;

  int get pinnedCount => pinnedIds.length;

  bool isPinned(String id) => pinnedIds.contains(id);

  bool get hasActiveFilters =>
      searchQuery.trim().isNotEmpty || selectedFilter != ImpactFilter.all;

  List<ImpactCardEntity> get filteredImpacts {
    return allImpacts
        .where((card) {
          final matchesFilter = switch (selectedFilter) {
            ImpactFilter.all => true,
            ImpactFilter.riding => card.category == ImpactCategory.riding,
            ImpactFilter.running => card.category == ImpactCategory.running,
            ImpactFilter.commute => card.category == ImpactCategory.commute,
            ImpactFilter.outdoor => card.category == ImpactCategory.outdoor,
            ImpactFilter.pinned => pinnedIds.contains(card.id),
          };
          return matchesFilter && card.matchesQuery(searchQuery);
        })
        .toList(growable: false);
  }

  ImpactDashboardState copyWith({
    HeroForecast? heroForecast,
    List<ImpactCardEntity>? allImpacts,
    String? searchQuery,
    ImpactFilter? selectedFilter,
    Set<String>? pinnedIds,
  }) {
    return ImpactDashboardState(
      heroForecast: heroForecast ?? this.heroForecast,
      allImpacts: allImpacts ?? this.allImpacts,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      pinnedIds: pinnedIds ?? this.pinnedIds,
    );
  }
}

/// Riverpod [Notifier] handling live search, category filtering, and pin toggles.
class ImpactDashboardNotifier extends Notifier<ImpactDashboardState> {
  @override
  ImpactDashboardState build() {
    final repository = ref.watch(weatherImpactRepositoryProvider);
    return ImpactDashboardState(
      heroForecast: repository.getHeroForecast(),
      allImpacts: repository.getImpactCards(),
      searchQuery: '',
      selectedFilter: ImpactFilter.all,
      pinnedIds: Set<String>.unmodifiable(repository.getDefaultPinnedIds()),
    );
  }

  void updateSearchQuery(String query) {
    if (state.searchQuery == query) {
      return;
    }
    state = state.copyWith(searchQuery: query);
  }

  void selectFilter(ImpactFilter filter) {
    if (state.selectedFilter == filter) {
      return;
    }
    state = state.copyWith(selectedFilter: filter);
  }

  void togglePin(String id) {
    final nextPinned = Set<String>.from(state.pinnedIds);
    if (!nextPinned.add(id)) {
      nextPinned.remove(id);
    }
    state = state.copyWith(pinnedIds: Set<String>.unmodifiable(nextPinned));
  }

  void togglePinnedQuickView() {
    final nextFilter = state.selectedFilter == ImpactFilter.pinned
        ? ImpactFilter.all
        : ImpactFilter.pinned;
    state = state.copyWith(selectedFilter: nextFilter);
  }

  void resetFilters() {
    state = state.copyWith(searchQuery: '', selectedFilter: ImpactFilter.all);
  }
}

final impactDashboardProvider =
    NotifierProvider<ImpactDashboardNotifier, ImpactDashboardState>(
      ImpactDashboardNotifier.new,
    );
