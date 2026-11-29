import 'package:flutter/material.dart';

/// Google Material 3 Blue HCT tonal palette and semantic status tokens.
abstract final class AppColors {
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF0B57D0),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFD3E3FD),
    onPrimaryContainer: Color(0xFF041E49),
    secondary: Color(0xFF00639B),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFC2E7FF),
    onSecondaryContainer: Color(0xFF001D35),
    tertiary: Color(0xFF137333),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFE6F4EA),
    onTertiaryContainer: Color(0xFF0D5225),
    error: Color(0xFFC5221F),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFCE8E6),
    onErrorContainer: Color(0xFFC5221F),
    surface: Color(0xFFF8F9FA),
    onSurface: Color(0xFF1F1F1F),
    onSurfaceVariant: Color(0xFF444746),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF0F4F9),
    surfaceContainer: Color(0xFFE9EEF6),
    surfaceContainerHigh: Color(0xFFDDE3EA),
    surfaceContainerHighest: Color(0xFFD3DBE5),
    outline: Color(0xFF747775),
    outlineVariant: Color(0xFFC4C7C5),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFF303030),
    onInverseSurface: Color(0xFFF2F2F2),
    inversePrimary: Color(0xFFA8C7FA),
  );

  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFA8C7FA),
    onPrimary: Color(0xFF062E6F),
    primaryContainer: Color(0xFF0842A0),
    onPrimaryContainer: Color(0xFFD3E3FD),
    secondary: Color(0xFF7FCFFF),
    onSecondary: Color(0xFF003355),
    secondaryContainer: Color(0xFF004A77),
    onSecondaryContainer: Color(0xFFC2E7FF),
    tertiary: Color(0xFFC4EED0),
    onTertiary: Color(0xFF0F5223),
    tertiaryContainer: Color(0xFF0F5223),
    onTertiaryContainer: Color(0xFFC4EED0),
    error: Color(0xFFF2B8B5),
    onError: Color(0xFF601410),
    errorContainer: Color(0xFF8C1D18),
    onErrorContainer: Color(0xFFF9DEDC),
    surface: Color(0xFF131314),
    onSurface: Color(0xFFE3E3E3),
    onSurfaceVariant: Color(0xFFC4C7C5),
    surfaceContainerLowest: Color(0xFF0E0E0F),
    surfaceContainerLow: Color(0xFF1E1F20),
    surfaceContainer: Color(0xFF282A2C),
    surfaceContainerHigh: Color(0xFF333537),
    surfaceContainerHighest: Color(0xFF3C3F41),
    outline: Color(0xFF8E918F),
    outlineVariant: Color(0xFF444746),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFFE3E3E3),
    onInverseSurface: Color(0xFF1F1F1F),
    inversePrimary: Color(0xFF0B57D0),
  );
}

/// Pair of tonal container & foreground colors for an impact status pill.
@immutable
class StatusTone {
  const StatusTone({required this.container, required this.onContainer});

  final Color container;
  final Color onContainer;

  static StatusTone lerp(StatusTone a, StatusTone b, double t) {
    return StatusTone(
      container: Color.lerp(a.container, b.container, t)!,
      onContainer: Color.lerp(a.onContainer, b.onContainer, t)!,
    );
  }
}

/// ThemeExtension supplying Google M3 semantic status pill colors.
@immutable
class ImpactStatusColors extends ThemeExtension<ImpactStatusColors> {
  const ImpactStatusColors({
    required this.optimal,
    required this.caution,
    required this.highImpact,
    required this.info,
  });

  final StatusTone optimal;
  final StatusTone caution;
  final StatusTone highImpact;
  final StatusTone info;

  static const ImpactStatusColors light = ImpactStatusColors(
    optimal: StatusTone(
      container: Color(0xFFE6F4EA),
      onContainer: Color(0xFF137333),
    ),
    caution: StatusTone(
      container: Color(0xFFFEF7E0),
      onContainer: Color(0xFFB06000),
    ),
    highImpact: StatusTone(
      container: Color(0xFFFCE8E6),
      onContainer: Color(0xFFC5221F),
    ),
    info: StatusTone(
      container: Color(0xFFE8F0FE),
      onContainer: Color(0xFF1967D2),
    ),
  );

  static const ImpactStatusColors dark = ImpactStatusColors(
    optimal: StatusTone(
      container: Color(0xFF0F5223),
      onContainer: Color(0xFFC4EED0),
    ),
    caution: StatusTone(
      container: Color(0xFF5B4300),
      onContainer: Color(0xFFFCE8B2),
    ),
    highImpact: StatusTone(
      container: Color(0xFF8C1D18),
      onContainer: Color(0xFFF9DEDC),
    ),
    info: StatusTone(
      container: Color(0xFF0842A0),
      onContainer: Color(0xFFD3E3FD),
    ),
  );

  @override
  ImpactStatusColors copyWith({
    StatusTone? optimal,
    StatusTone? caution,
    StatusTone? highImpact,
    StatusTone? info,
  }) {
    return ImpactStatusColors(
      optimal: optimal ?? this.optimal,
      caution: caution ?? this.caution,
      highImpact: highImpact ?? this.highImpact,
      info: info ?? this.info,
    );
  }

  @override
  ImpactStatusColors lerp(ThemeExtension<ImpactStatusColors>? other, double t) {
    if (other is! ImpactStatusColors) {
      return this;
    }
    return ImpactStatusColors(
      optimal: StatusTone.lerp(optimal, other.optimal, t),
      caution: StatusTone.lerp(caution, other.caution, t),
      highImpact: StatusTone.lerp(highImpact, other.highImpact, t),
      info: StatusTone.lerp(info, other.info, t),
    );
  }
}

/// ThemeExtension providing atmospheric photo scrim and foreground tokens.
@immutable
class AtmosphericOverlayColors
    extends ThemeExtension<AtmosphericOverlayColors> {
  const AtmosphericOverlayColors({
    required this.heroScrimTop,
    required this.heroScrimBottom,
    required this.onHeroScrim,
    required this.onHeroScrimMuted,
    required this.cardScrimTop,
    required this.cardScrimBottom,
  });

  final Color heroScrimTop;
  final Color heroScrimBottom;
  final Color onHeroScrim;
  final Color onHeroScrimMuted;
  final Color cardScrimTop;
  final Color cardScrimBottom;

  static const AtmosphericOverlayColors light = AtmosphericOverlayColors(
    heroScrimTop: Color(0x5C0E1726),
    heroScrimBottom: Color(0xC70E1726),
    onHeroScrim: Color(0xFFFFFFFF),
    onHeroScrimMuted: Color(0xE0FFFFFF),
    cardScrimTop: Color(0x4D000000),
    cardScrimBottom: Color(0x0A000000),
  );

  static const AtmosphericOverlayColors dark = AtmosphericOverlayColors(
    heroScrimTop: Color(0x660E1726),
    heroScrimBottom: Color(0xD10E1726),
    onHeroScrim: Color(0xFFFFFFFF),
    onHeroScrimMuted: Color(0xE0FFFFFF),
    cardScrimTop: Color(0x59000000),
    cardScrimBottom: Color(0x14000000),
  );

  @override
  AtmosphericOverlayColors copyWith({
    Color? heroScrimTop,
    Color? heroScrimBottom,
    Color? onHeroScrim,
    Color? onHeroScrimMuted,
    Color? cardScrimTop,
    Color? cardScrimBottom,
  }) {
    return AtmosphericOverlayColors(
      heroScrimTop: heroScrimTop ?? this.heroScrimTop,
      heroScrimBottom: heroScrimBottom ?? this.heroScrimBottom,
      onHeroScrim: onHeroScrim ?? this.onHeroScrim,
      onHeroScrimMuted: onHeroScrimMuted ?? this.onHeroScrimMuted,
      cardScrimTop: cardScrimTop ?? this.cardScrimTop,
      cardScrimBottom: cardScrimBottom ?? this.cardScrimBottom,
    );
  }

  @override
  AtmosphericOverlayColors lerp(
    ThemeExtension<AtmosphericOverlayColors>? other,
    double t,
  ) {
    if (other is! AtmosphericOverlayColors) {
      return this;
    }
    return AtmosphericOverlayColors(
      heroScrimTop: Color.lerp(heroScrimTop, other.heroScrimTop, t)!,
      heroScrimBottom: Color.lerp(heroScrimBottom, other.heroScrimBottom, t)!,
      onHeroScrim: Color.lerp(onHeroScrim, other.onHeroScrim, t)!,
      onHeroScrimMuted: Color.lerp(
        onHeroScrimMuted,
        other.onHeroScrimMuted,
        t,
      )!,
      cardScrimTop: Color.lerp(cardScrimTop, other.cardScrimTop, t)!,
      cardScrimBottom: Color.lerp(cardScrimBottom, other.cardScrimBottom, t)!,
    );
  }
}
