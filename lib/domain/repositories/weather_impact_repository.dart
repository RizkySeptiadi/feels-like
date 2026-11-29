import '../entities/hero_forecast.dart';
import '../entities/impact_card_entity.dart';

/// Contract for providing weather human-impact briefings and cards.
abstract interface class WeatherImpactRepository {
  HeroForecast getHeroForecast();

  List<ImpactCardEntity> getImpactCards();

  Set<String> getDefaultPinnedIds();
}
