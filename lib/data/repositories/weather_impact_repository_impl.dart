import '../../domain/entities/hero_forecast.dart';
import '../../domain/entities/impact_card_entity.dart';
import '../../domain/repositories/weather_impact_repository.dart';
import '../datasources/dummy_weather_datasource.dart';

/// Concrete [WeatherImpactRepository] backed by [DummyWeatherDatasource].
class WeatherImpactRepositoryImpl implements WeatherImpactRepository {
  const WeatherImpactRepositoryImpl([
    this._datasource = const DummyWeatherDatasource(),
  ]);

  final DummyWeatherDatasource _datasource;

  @override
  HeroForecast getHeroForecast() => _datasource.fetchHeroForecast();

  @override
  List<ImpactCardEntity> getImpactCards() => _datasource.fetchImpactCards();

  @override
  Set<String> getDefaultPinnedIds() => _datasource.fetchDefaultPinnedIds();
}
