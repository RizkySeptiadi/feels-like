/// Activity domains supported by FeelsLike impact cards.
enum ImpactCategory {
  riding('Riding'),
  running('Running'),
  commute('Commute'),
  outdoor('Outdoor');

  const ImpactCategory(this.label);
  final String label;
}

/// Semantic severity/opportunity level for an impact alert.
enum ImpactLevel {
  optimal('OPTIMAL'),
  caution('CAUTION'),
  highImpact('HIGH'),
  info('INFO');

  const ImpactLevel(this.badgeLabel);
  final String badgeLabel;
}

/// Immutable human-impact weather verdict card entity.
class ImpactCardEntity {
  const ImpactCardEntity({
    required this.id,
    required this.category,
    required this.level,
    required this.title,
    required this.verdict,
    required this.timeWindow,
    required this.metricPill,
    required this.tags,
    required this.imageAssetPath,
  });

  final String id;
  final ImpactCategory category;
  final ImpactLevel level;
  final String title;
  final String verdict;
  final String timeWindow;
  final String metricPill;
  final List<String> tags;
  final String imageAssetPath;

  /// Matches [query] case-insensitively across title, verdict, metric, or tags.
  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return true;
    }
    return title.toLowerCase().contains(normalized) ||
        verdict.toLowerCase().contains(normalized) ||
        timeWindow.toLowerCase().contains(normalized) ||
        metricPill.toLowerCase().contains(normalized) ||
        category.label.toLowerCase().contains(normalized) ||
        tags.any((tag) => tag.toLowerCase().contains(normalized));
  }

  ImpactCardEntity copyWith({
    String? id,
    ImpactCategory? category,
    ImpactLevel? level,
    String? title,
    String? verdict,
    String? timeWindow,
    String? metricPill,
    List<String>? tags,
    String? imageAssetPath,
  }) {
    return ImpactCardEntity(
      id: id ?? this.id,
      category: category ?? this.category,
      level: level ?? this.level,
      title: title ?? this.title,
      verdict: verdict ?? this.verdict,
      timeWindow: timeWindow ?? this.timeWindow,
      metricPill: metricPill ?? this.metricPill,
      tags: tags ?? this.tags,
      imageAssetPath: imageAssetPath ?? this.imageAssetPath,
    );
  }
}
