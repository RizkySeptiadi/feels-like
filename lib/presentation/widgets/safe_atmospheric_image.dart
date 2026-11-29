import 'package:flutter/material.dart';

/// Offline-safe atmospheric [Image.asset] with an M3 tonal icon fallback.
class SafeAtmosphericImage extends StatelessWidget {
  const SafeAtmosphericImage({
    super.key,
    required this.assetPath,
    required this.fallbackIcon,
    this.iconSize = 32,
  });

  final String assetPath;
  final IconData fallbackIcon;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Image.asset(
      assetPath,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: colorScheme.secondaryContainer,
          alignment: Alignment.center,
          child: Icon(
            fallbackIcon,
            size: iconSize,
            color: colorScheme.onSecondaryContainer,
          ),
        );
      },
    );
  }
}
