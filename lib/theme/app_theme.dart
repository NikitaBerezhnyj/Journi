import 'package:flutter/material.dart';

final _themes = <Brightness, ThemeData>{};

/// Cached: deriving the scheme from the seed takes milliseconds, and the
/// theme is asked for on every app rebuild and by each settings thumbnail.
ThemeData appTheme(Brightness brightness) =>
    _themes.putIfAbsent(brightness, () => _buildAppTheme(brightness));

ThemeData _buildAppTheme(Brightness brightness) {
  final cs = ColorScheme.fromSeed(
    seedColor: const Color(0xFF5C6BC0),
    brightness: brightness,
    // Fidelity keeps the brand indigo's own saturation instead of muting it.
    dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
  );
  final isLight = brightness == Brightness.light;
  final ground = isLight ? cs.surfaceContainerLow : cs.surface;
  final base = ThemeData(colorScheme: cs, useMaterial3: true);

  return base.copyWith(
    scaffoldBackgroundColor: ground,
    appBarTheme: AppBarTheme(
      backgroundColor: ground,
      scrolledUnderElevation: 0,
    ),
    cardTheme: CardThemeData(
      color: isLight ? cs.surfaceContainerLowest : cs.surfaceContainerHigh,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    textTheme: base.textTheme.copyWith(
      // The streak count is the one monumental number in the app.
      displayLarge: base.textTheme.displayLarge?.copyWith(
        fontSize: 88,
        fontWeight: FontWeight.w800,
        height: 1,
        letterSpacing: -2,
        color: cs.primary,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    ),
  );
}
