import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_spacing.dart';
import 'app_colors.dart';

/// Material Design 3 Expressive themes (Light & Dark) for FeelsLike.
abstract final class AppTheme {
  static ThemeData light() => _buildTheme(
    colorScheme: AppColors.lightColorScheme,
    statusColors: ImpactStatusColors.light,
    overlayColors: AtmosphericOverlayColors.light,
  );

  static ThemeData dark() => _buildTheme(
    colorScheme: AppColors.darkColorScheme,
    statusColors: ImpactStatusColors.dark,
    overlayColors: AtmosphericOverlayColors.dark,
  );

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required ImpactStatusColors statusColors,
    required AtmosphericOverlayColors overlayColors,
  }) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
    );

    final textTheme = _buildTextTheme(baseTheme.textTheme, colorScheme);

    return baseTheme.copyWith(
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[statusColors, overlayColors],
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colorScheme.surfaceContainerLow,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadii.bentoCardBorder,
          side: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ),
      chipTheme: baseTheme.chipTheme.copyWith(
        showCheckmark: false,
        elevation: 0,
        pressElevation: 0,
        backgroundColor: colorScheme.surfaceContainerLow,
        selectedColor: colorScheme.primaryContainer,
        labelStyle: textTheme.labelLarge?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        secondaryLabelStyle: textTheme.labelLarge?.copyWith(
          color: colorScheme.onPrimaryContainer,
        ),
        shape: RoundedRectangleBorder(borderRadius: AppRadii.pillBorder),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
        labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(0, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(borderRadius: AppRadii.pillBorder),
          textStyle: textTheme.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(
            AppSpacing.minTouchTarget,
            AppSpacing.minTouchTarget,
          ),
        ),
      ),
    );
  }

  static TextTheme _buildTextTheme(TextTheme base, ColorScheme colorScheme) {
    const tabular = <FontFeature>[FontFeature.tabularFigures()];
    final jakartaBase = GoogleFonts.plusJakartaSansTextTheme(base);

    return jakartaBase
        .copyWith(
          displayLarge: GoogleFonts.plusJakartaSans(
            fontSize: 56,
            fontWeight: FontWeight.w600,
            height: 1.1,
            letterSpacing: -1.5,
            fontFeatures: tabular,
            color: colorScheme.onSurface,
          ),
          headlineSmall: GoogleFonts.plusJakartaSans(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            height: 1.25,
            letterSpacing: -0.2,
            fontFeatures: tabular,
            color: colorScheme.onSurface,
          ),
          titleMedium: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            height: 1.3,
            fontFeatures: tabular,
            color: colorScheme.onSurface,
          ),
          bodyMedium: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.45,
            fontFeatures: tabular,
            color: colorScheme.onSurfaceVariant,
          ),
          bodySmall: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.35,
            fontFeatures: tabular,
            color: colorScheme.onSurfaceVariant,
          ),
          labelLarge: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.2,
            fontFeatures: tabular,
            color: colorScheme.onSurface,
          ),
          labelMedium: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            height: 1.2,
            fontFeatures: tabular,
            color: colorScheme.onSurface,
          ),
          labelSmall: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            height: 1.2,
            letterSpacing: 0.3,
            fontFeatures: tabular,
            color: colorScheme.onSurfaceVariant,
          ),
        )
        .apply(
          bodyColor: colorScheme.onSurfaceVariant,
          displayColor: colorScheme.onSurface,
        );
  }
}
