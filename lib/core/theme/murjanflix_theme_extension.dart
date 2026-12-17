// ─── MurjanFlix ThemeExtension ────────────────────────────────────────────
// Exposes semantic colour roles to widgets via Theme.of(context).extension.
// Trade-off: ThemeExtension is boilerplate-heavy but is the Flutter-idiomatic,
// tree-safe alternative to raw singletons.

import 'package:flutter/material.dart';
import 'tokens/primitives.dart';
import 'tokens/semantic.dart';

@immutable
class MurjanFlixColors extends ThemeExtension<MurjanFlixColors> {
  const MurjanFlixColors({
    required this.brand,
    required this.brandVariant,
    required this.accent,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.surfaceOverlay,
    required this.onBackground,
    required this.onSurface,
    required this.onSurfaceMuted,
    required this.onBrand,
    required this.error,
    required this.success,
    required this.info,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.navBackground,
    required this.cardScrim,
  });

  final Color brand;
  final Color brandVariant;
  final Color accent;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color surfaceOverlay;
  final Color onBackground;
  final Color onSurface;
  final Color onSurfaceMuted;
  final Color onBrand;
  final Color error;
  final Color success;
  final Color info;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color navBackground;
  final Color cardScrim;

  static const MurjanFlixColors light = MurjanFlixColors(
    brand          : SemanticColorsLight.brand,
    brandVariant   : SemanticColorsLight.brandVariant,
    accent         : SemanticColorsLight.accent,
    background     : SemanticColorsLight.background,
    surface        : SemanticColorsLight.surface,
    surfaceVariant : SemanticColorsLight.surfaceVariant,
    surfaceOverlay : SemanticColorsLight.surfaceOverlay,
    onBackground   : SemanticColorsLight.onBackground,
    onSurface      : SemanticColorsLight.onSurface,
    onSurfaceMuted : SemanticColorsLight.onSurfaceMuted,
    onBrand        : SemanticColorsLight.onBrand,
    error          : SemanticColorsLight.error,
    success        : SemanticColorsLight.success,
    info           : SemanticColorsLight.info,
    shimmerBase    : SemanticColorsLight.shimmerBase,
    shimmerHighlight: SemanticColorsLight.shimmerHighlight,
    navBackground  : SemanticColorsLight.navBackground,
    cardScrim      : SemanticColorsLight.cardScrim,
  );

  static const MurjanFlixColors dark = MurjanFlixColors(
    brand          : SemanticColorsDark.brand,
    brandVariant   : SemanticColorsDark.brandVariant,
    accent         : SemanticColorsDark.accent,
    background     : SemanticColorsDark.background,
    surface        : SemanticColorsDark.surface,
    surfaceVariant : SemanticColorsDark.surfaceVariant,
    surfaceOverlay : SemanticColorsDark.surfaceOverlay,
    onBackground   : SemanticColorsDark.onBackground,
    onSurface      : SemanticColorsDark.onSurface,
    onSurfaceMuted : SemanticColorsDark.onSurfaceMuted,
    onBrand        : SemanticColorsDark.onBrand,
    error          : SemanticColorsDark.error,
    success        : SemanticColorsDark.success,
    info           : SemanticColorsDark.info,
    shimmerBase    : SemanticColorsDark.shimmerBase,
    shimmerHighlight: SemanticColorsDark.shimmerHighlight,
    navBackground  : SemanticColorsDark.navBackground,
    cardScrim      : SemanticColorsDark.cardScrim,
  );

  @override
  MurjanFlixColors copyWith({
    Color? brand, Color? brandVariant, Color? accent,
    Color? background, Color? surface, Color? surfaceVariant,
    Color? surfaceOverlay, Color? onBackground, Color? onSurface,
    Color? onSurfaceMuted, Color? onBrand, Color? error,
    Color? success, Color? info, Color? shimmerBase,
    Color? shimmerHighlight, Color? navBackground, Color? cardScrim,
  }) => MurjanFlixColors(
    brand          : brand          ?? this.brand,
    brandVariant   : brandVariant   ?? this.brandVariant,
    accent         : accent         ?? this.accent,
    background     : background     ?? this.background,
    surface        : surface        ?? this.surface,
    surfaceVariant : surfaceVariant ?? this.surfaceVariant,
    surfaceOverlay : surfaceOverlay ?? this.surfaceOverlay,
    onBackground   : onBackground   ?? this.onBackground,
    onSurface      : onSurface      ?? this.onSurface,
    onSurfaceMuted : onSurfaceMuted ?? this.onSurfaceMuted,
    onBrand        : onBrand        ?? this.onBrand,
    error          : error          ?? this.error,
    success        : success        ?? this.success,
    info           : info           ?? this.info,
    shimmerBase    : shimmerBase    ?? this.shimmerBase,
    shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
    navBackground  : navBackground  ?? this.navBackground,
    cardScrim      : cardScrim      ?? this.cardScrim,
  );

  @override
  MurjanFlixColors lerp(MurjanFlixColors? other, double t) {
    if (other == null) return this;
    return MurjanFlixColors(
      brand          : Color.lerp(brand,          other.brand,          t)!,
      brandVariant   : Color.lerp(brandVariant,   other.brandVariant,   t)!,
      accent         : Color.lerp(accent,          other.accent,         t)!,
      background     : Color.lerp(background,      other.background,     t)!,
      surface        : Color.lerp(surface,          other.surface,       t)!,
      surfaceVariant : Color.lerp(surfaceVariant,  other.surfaceVariant, t)!,
      surfaceOverlay : Color.lerp(surfaceOverlay,  other.surfaceOverlay, t)!,
      onBackground   : Color.lerp(onBackground,    other.onBackground,   t)!,
      onSurface      : Color.lerp(onSurface,        other.onSurface,     t)!,
      onSurfaceMuted : Color.lerp(onSurfaceMuted,  other.onSurfaceMuted, t)!,
      onBrand        : Color.lerp(onBrand,          other.onBrand,       t)!,
      error          : Color.lerp(error,            other.error,         t)!,
      success        : Color.lerp(success,          other.success,       t)!,
      info           : Color.lerp(info,             other.info,          t)!,
      shimmerBase    : Color.lerp(shimmerBase,      other.shimmerBase,   t)!,
      shimmerHighlight: Color.lerp(shimmerHighlight, other.shimmerHighlight, t)!,
      navBackground  : Color.lerp(navBackground,   other.navBackground,  t)!,
      cardScrim      : Color.lerp(cardScrim,        other.cardScrim,     t)!,
    );
  }
}

// ── Convenience accessor ──────────────────────────────────────────────────────
extension MurjanFlixThemeX on BuildContext {
  MurjanFlixColors get mfx =>
      Theme.of(this).extension<MurjanFlixColors>() ?? MurjanFlixColors.dark;
}
