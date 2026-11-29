import 'package:flutter/widgets.dart';

/// 4dp / 8dp Material Design 3 spacing and shape tokens for FeelsLike.
abstract final class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 28.0;

  static const double screenPadding = lg;
  static const double sectionGap = lg;
  static const double gridSpacing = md;
  static const double cardPadding = 14.0;
  static const double minTouchTarget = 48.0;

  static const double searchBarHeight = 52.0;
  static const double bentoImageHeight = 88.0;
  static const double bentoCardMainAxisExtent = 272.0;

  static const EdgeInsets screenHorizontalPadding = EdgeInsets.symmetric(
    horizontal: screenPadding,
  );
}

/// Canonical Google Material 3 shape radius constants.
abstract final class AppRadii {
  static const double heroCard = 28.0;
  static const double bentoCard = 24.0;
  static const double searchBar = 28.0;
  static const double pill = 20.0;
  static const double metricTile = 16.0;

  static BorderRadius get heroCardBorder => BorderRadius.circular(heroCard);
  static BorderRadius get bentoCardBorder => BorderRadius.circular(bentoCard);
  static BorderRadius get searchBarBorder => BorderRadius.circular(searchBar);
  static BorderRadius get pillBorder => BorderRadius.circular(pill);
  static BorderRadius get metricTileBorder => BorderRadius.circular(metricTile);
}
