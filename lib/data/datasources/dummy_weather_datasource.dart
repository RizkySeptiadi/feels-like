import '../../domain/entities/hero_forecast.dart';
import '../../domain/entities/impact_card_entity.dart';

/// Immutable local dummy weather & human-impact dataset for Bandung, ID.
class DummyWeatherDatasource {
  const DummyWeatherDatasource();

  static const HeroForecast heroForecast = HeroForecast(
    location: 'Bandung, ID',
    updatedLabel: 'Feels like right now · 14:00 WIB',
    feelsLikeTemp: '31°',
    actualTemp: '28°',
    conditionLabel: 'Clear Window',
    headlineVerdict: 'Clear until 16:30 · High UV Window',
    subVerdict:
        'Comfortable breeze in shade; pack rain gear before evening commute.',
    backdropAssetPath: 'assets/images/hero_bandung.jpg',
    quickMetrics: <HeroQuickMetric>[
      HeroQuickMetric(
        label: 'UV Index',
        value: '8 · High',
        kind: HeroMetricKind.uvIndex,
      ),
      HeroQuickMetric(
        label: 'Air Quality',
        value: '42 · Good',
        kind: HeroMetricKind.airQuality,
      ),
      HeroQuickMetric(
        label: 'Rain ETA',
        value: '16:30 WIB',
        kind: HeroMetricKind.rainEta,
      ),
    ],
  );

  static const Set<String> defaultPinnedIds = <String>{'imp_01', 'imp_03'};

  static const List<ImpactCardEntity> impactCards = <ImpactCardEntity>[
    ImpactCardEntity(
      id: 'imp_01',
      category: ImpactCategory.running,
      level: ImpactLevel.optimal,
      title: 'Zone 2 Run Window',
      verdict:
          'Cool breeze after 16:30 drops heat stress to comfortable levels.',
      timeWindow: '16:30 – 18:15',
      metricPill: '25° Feels',
      tags: <String>['run', 'running', 'jog', 'pace', 'evening', 'cool'],
      imageAssetPath: 'assets/images/impact_run_evening.jpg',
    ),
    ImpactCardEntity(
      id: 'imp_02',
      category: ImpactCategory.riding,
      level: ImpactLevel.highImpact,
      title: 'Visor Fog & Glare',
      verdict:
          'Sudden 16:30 shower + warm asphalt creates heavy helmet visor fog.',
      timeWindow: '16:30 – 19:00',
      metricPill: '86% RH',
      tags: <String>['motor', 'motorcycle', 'riding', 'visor', 'rain', 'fog'],
      imageAssetPath: 'assets/images/impact_visor_fog.jpg',
    ),
    ImpactCardEntity(
      id: 'imp_03',
      category: ImpactCategory.commute,
      level: ImpactLevel.caution,
      title: 'Rain-Pause Commute',
      verdict: 'Leave before 16:15 or wait until 18:00 to avoid peak downpour.',
      timeWindow: 'Leave < 16:15',
      metricPill: '75% Rain',
      tags: <String>['commute', 'rain', 'traffic', 'pulang', 'umbrella'],
      imageAssetPath: 'assets/images/impact_rain_commute.jpg',
    ),
    ImpactCardEntity(
      id: 'imp_04',
      category: ImpactCategory.outdoor,
      level: ImpactLevel.highImpact,
      title: 'Direct UV Exposure',
      verdict:
          'Peak solar index until 15:00; sunscreen SPF 50+ strongly advised.',
      timeWindow: '11:00 – 15:00',
      metricPill: 'UV 8',
      tags: <String>['sun', 'uv', 'sunburn', 'outdoor', 'heat', 'sunscreen'],
      imageAssetPath: 'assets/images/impact_uv_sun.jpg',
    ),
    ImpactCardEntity(
      id: 'imp_05',
      category: ImpactCategory.running,
      level: ImpactLevel.caution,
      title: 'Midday Sweat Rate',
      verdict: 'High dew point makes midday tempo sessions feel 4° hotter.',
      timeWindow: '12:00 – 15:30',
      metricPill: 'Dew 22°',
      tags: <String>['run', 'tempo', 'sweat', 'hydration', 'humid'],
      imageAssetPath: 'assets/images/impact_sweat_midday.jpg',
    ),
    ImpactCardEntity(
      id: 'imp_06',
      category: ImpactCategory.riding,
      level: ImpactLevel.optimal,
      title: 'Crosswind Stability',
      verdict:
          'Light 9 km/h breeze — smooth highway and flyover riding conditions.',
      timeWindow: 'Now – 16:00',
      metricPill: '9 km/h',
      tags: <String>['wind', 'riding', 'flyover', 'motor', 'safe'],
      imageAssetPath: 'assets/images/impact_crosswind.jpg',
    ),
    ImpactCardEntity(
      id: 'imp_07',
      category: ImpactCategory.outdoor,
      level: ImpactLevel.optimal,
      title: 'Golden Hour Clarity',
      verdict: 'Post-rain air wash clears haze for crisp sunset visibility.',
      timeWindow: '17:45 – 18:15',
      metricPill: '14 km Vis',
      tags: <String>['sunset', 'photo', 'golden hour', 'sky', 'clear'],
      imageAssetPath: 'assets/images/impact_golden_hour.jpg',
    ),
    ImpactCardEntity(
      id: 'imp_08',
      category: ImpactCategory.commute,
      level: ImpactLevel.info,
      title: 'Evening Jacket Index',
      verdict:
          'Temperature drops quickly to 21° after sunset; bring a light layer.',
      timeWindow: 'After 19:00',
      metricPill: '21° Night',
      tags: <String>['cold', 'jacket', 'night', 'commute', 'breeze'],
      imageAssetPath: 'assets/images/impact_evening_jacket.jpg',
    ),
  ];

  HeroForecast fetchHeroForecast() => heroForecast;

  List<ImpactCardEntity> fetchImpactCards() => impactCards;

  Set<String> fetchDefaultPinnedIds() => defaultPinnedIds;
}
