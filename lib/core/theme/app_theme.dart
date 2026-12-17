import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'murjanflix_theme_extension.dart';
import 'tokens/primitives.dart';

abstract final class AppTheme {
  static ThemeData dark()  => _build(Brightness.dark);
  static ThemeData light() => _build(Brightness.light);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final colors = isDark ? MurjanFlixColors.dark : MurjanFlixColors.light;

    final cs = ColorScheme(
      brightness             : brightness,
      primary                : colors.brand,
      onPrimary              : colors.onBrand,
      primaryContainer       : colors.brandVariant,
      onPrimaryContainer     : colors.onBrand,
      secondary              : colors.accent,
      onSecondary            : Primitives.neutral900,
      secondaryContainer     : isDark ? Primitives.gold700 : Primitives.gold100,
      onSecondaryContainer   : Primitives.neutral900,
      surface                : colors.surface,
      onSurface              : colors.onSurface,
      surfaceContainerHighest: colors.surfaceVariant,
      error                  : colors.error,
      onError                : Primitives.neutral000,
    );

    final base = ThemeData(
      useMaterial3           : true,
      brightness             : brightness,
      colorScheme            : cs,
      scaffoldBackgroundColor: colors.background,
      extensions             : [colors],
    );

    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displayLarge : GoogleFonts.inter(fontSize: Primitives.fs48, fontWeight: FontWeight.w700, letterSpacing: -1.5, color: colors.onSurface),
      displayMedium: GoogleFonts.inter(fontSize: Primitives.fs40, fontWeight: FontWeight.w700, letterSpacing: -1,   color: colors.onSurface),
      displaySmall : GoogleFonts.inter(fontSize: Primitives.fs36, fontWeight: FontWeight.w800, letterSpacing: -0.5, color: colors.onSurface),
      headlineLarge : GoogleFonts.inter(fontSize: Primitives.fs28, fontWeight: FontWeight.w700, color: colors.onSurface),
      headlineMedium: GoogleFonts.inter(fontSize: Primitives.fs24, fontWeight: FontWeight.w700, color: colors.onSurface),
      headlineSmall : GoogleFonts.inter(fontSize: Primitives.fs18, fontWeight: FontWeight.w700, color: colors.onSurface),
      titleLarge  : GoogleFonts.inter(fontSize: Primitives.fs18, fontWeight: FontWeight.w600, color: colors.onSurface),
      titleMedium : GoogleFonts.inter(fontSize: Primitives.fs16, fontWeight: FontWeight.w500, color: colors.onSurface),
      titleSmall  : GoogleFonts.inter(fontSize: Primitives.fs14, fontWeight: FontWeight.w500, color: colors.onSurface),
      bodyLarge   : GoogleFonts.inter(fontSize: Primitives.fs16, fontWeight: FontWeight.w400, color: colors.onSurface),
      bodyMedium  : GoogleFonts.inter(fontSize: Primitives.fs14, fontWeight: FontWeight.w400, color: colors.onSurface),
      bodySmall   : GoogleFonts.inter(fontSize: Primitives.fs12, fontWeight: FontWeight.w400, color: colors.onSurfaceMuted),
      labelLarge  : GoogleFonts.inter(fontSize: Primitives.fs14, fontWeight: FontWeight.w600, letterSpacing: 0,   color: colors.onSurface),
      labelMedium : GoogleFonts.inter(fontSize: Primitives.fs12, fontWeight: FontWeight.w500, letterSpacing: 0,   color: colors.onSurfaceMuted),
      labelSmall  : GoogleFonts.inter(fontSize: Primitives.fs10, fontWeight: FontWeight.w500, letterSpacing: 0,   color: colors.onSurfaceMuted),
    );

    return base.copyWith(
      textTheme       : textTheme,
      primaryTextTheme: textTheme,

      appBarTheme: AppBarTheme(
        backgroundColor          : Colors.transparent,
        foregroundColor          : colors.onSurface,
        elevation                : 0,
        scrolledUnderElevation   : 0,
        surfaceTintColor         : Colors.transparent,
        titleTextStyle           : textTheme.titleLarge?.copyWith(color: colors.onSurface),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Primitives.shahidBg.withValues(alpha: 0.94),
        indicatorColor : Colors.transparent,
        labelBehavior  : NavigationDestinationLabelBehavior.onlyShowSelected,
        iconTheme      : WidgetStateProperty.resolveWith((states) {
          final active = states.contains(WidgetState.selected);
          return IconThemeData(
            color: active ? colors.brand : colors.onSurfaceMuted,
            size : 22,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final active = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            color     : active ? colors.brand : colors.onSurfaceMuted,
            fontSize  : 11,
            fontWeight: FontWeight.w600,
          );
        }),
      ),

      navigationRailTheme: NavigationRailThemeData(
        backgroundColor        : Primitives.shahidBg,
        indicatorColor         : Colors.transparent,
        selectedIconTheme      : IconThemeData(color: colors.brand, size: 22),
        unselectedIconTheme    : IconThemeData(color: colors.onSurfaceMuted, size: 22),
        selectedLabelTextStyle : textTheme.labelSmall?.copyWith(color: colors.brand),
        unselectedLabelTextStyle: textTheme.labelSmall?.copyWith(color: colors.onSurfaceMuted),
        minWidth               : 72,
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.brand,
          foregroundColor: Primitives.neutral000,
          minimumSize    : const Size(44, 44),
          shape          : const RoundedRectangleBorder(),
          padding        : const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle      : textTheme.labelLarge,
          elevation      : 0,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.brand,
          foregroundColor: Primitives.neutral000,
          minimumSize    : const Size(44, 44),
          shape          : const RoundedRectangleBorder(),
          padding        : const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle      : textTheme.labelLarge,
          elevation      : 0,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.onSurface,
          minimumSize    : const Size(44, 44),
          side           : BorderSide(color: colors.onSurface.withValues(alpha: 0.6)),
          shape          : const RoundedRectangleBorder(),
          padding        : const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle      : textTheme.labelLarge,
        ),
      ),

      chipTheme: ChipThemeData(
        backgroundColor : colors.surfaceVariant,
        selectedColor   : colors.brand,
        labelStyle      : textTheme.labelMedium?.copyWith(color: colors.onSurface, fontSize: 12),
        padding         : const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape           : RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Primitives.r2),
        ),
        side: BorderSide.none,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled      : true,
        fillColor   : Primitives.shahidSurfaceVar,
        hintStyle   : textTheme.bodyMedium?.copyWith(color: colors.onSurfaceMuted),
        border      : OutlineInputBorder(
          borderRadius: BorderRadius.circular(Primitives.r4),
          borderSide  : BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Primitives.r4),
          borderSide  : BorderSide(color: colors.brand, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),

      cardTheme: CardThemeData(
        color    : Primitives.shahidSurface,
        elevation: 0,
        shape    : RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Primitives.r4),
        ),
        margin: EdgeInsets.zero,
      ),
    );
  }
}
