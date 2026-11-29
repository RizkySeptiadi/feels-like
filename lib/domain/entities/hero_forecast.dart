/// Kind of quick atmospheric metric displayed in the Hero Verdict Card.
enum HeroMetricKind { uvIndex, airQuality, rainEta }

/// Immutable quick metric item inside [HeroForecast].
class HeroQuickMetric {
  const HeroQuickMetric({
    required this.label,
    required this.value,
    required this.kind,
  });

  final String label;
  final String value;
  final HeroMetricKind kind;

  HeroQuickMetric copyWith({
    String? label,
    String? value,
    HeroMetricKind? kind,
  }) {
    return HeroQuickMetric(
      label: label ?? this.label,
      value: value ?? this.value,
      kind: kind ?? this.kind,
    );
  }
}

/// Immutable top-level atmospheric briefing entity.
class HeroForecast {
  const HeroForecast({
    required this.location,
    required this.updatedLabel,
    required this.feelsLikeTemp,
    required this.actualTemp,
    required this.conditionLabel,
    required this.headlineVerdict,
    required this.subVerdict,
    required this.backdropAssetPath,
    required this.quickMetrics,
  });

  final String location;
  final String updatedLabel;
  final String feelsLikeTemp;
  final String actualTemp;
  final String conditionLabel;
  final String headlineVerdict;
  final String subVerdict;
  final String backdropAssetPath;
  final List<HeroQuickMetric> quickMetrics;

  HeroForecast copyWith({
    String? location,
    String? updatedLabel,
    String? feelsLikeTemp,
    String? actualTemp,
    String? conditionLabel,
    String? headlineVerdict,
    String? subVerdict,
    String? backdropAssetPath,
    List<HeroQuickMetric>? quickMetrics,
  }) {
    return HeroForecast(
      location: location ?? this.location,
      updatedLabel: updatedLabel ?? this.updatedLabel,
      feelsLikeTemp: feelsLikeTemp ?? this.feelsLikeTemp,
      actualTemp: actualTemp ?? this.actualTemp,
      conditionLabel: conditionLabel ?? this.conditionLabel,
      headlineVerdict: headlineVerdict ?? this.headlineVerdict,
      subVerdict: subVerdict ?? this.subVerdict,
      backdropAssetPath: backdropAssetPath ?? this.backdropAssetPath,
      quickMetrics: quickMetrics ?? this.quickMetrics,
    );
  }
}
