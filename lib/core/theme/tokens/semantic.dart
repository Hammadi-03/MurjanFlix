// ─── MurjanFlix Design Tokens – Semantic Layer ───────────────────────────
import 'package:flutter/material.dart';
import 'primitives.dart';

abstract final class SemanticColorsLight {
  static const Color brand          = Primitives.coral500;
  static const Color brandVariant   = Primitives.coral600;
  static const Color accent         = Primitives.gold500;
  static const Color background     = Primitives.neutral50;
  static const Color surface        = Primitives.neutral000;
  static const Color surfaceVariant = Primitives.neutral100;
  static const Color surfaceOverlay = Primitives.neutral150;
  static const Color onBackground   = Primitives.neutral850;
  static const Color onSurface      = Primitives.neutral800;
  static const Color onSurfaceMuted = Primitives.neutral400;
  static const Color onBrand        = Primitives.neutral000;
  static const Color error          = Primitives.red400;
  static const Color success        = Primitives.green400;
  static const Color info           = Primitives.blue400;
  static const Color shimmerBase    = Primitives.neutral100;
  static const Color shimmerHighlight = Primitives.neutral000;
  static const Color navBackground  = Primitives.neutral000;
  static const Color cardScrim      = Color(0x66000000);
}

abstract final class SemanticColorsDark {
  static const Color brand          = Primitives.shahidBlue;
  static const Color brandVariant   = Primitives.shahidBlueDark;
  static const Color accent         = Primitives.gold300;
  static const Color background     = Primitives.shahidBg;
  static const Color surface        = Primitives.shahidSurface;
  static const Color surfaceVariant = Primitives.shahidSurfaceVar;
  static const Color surfaceOverlay = Primitives.shahidBorder;
  static const Color onBackground   = Primitives.shahidText;
  static const Color onSurface      = Primitives.shahidText;
  static const Color onSurfaceMuted = Primitives.shahidTextMuted;
  static const Color onBrand        = Primitives.shahidText;
  static const Color error          = Primitives.red400;
  static const Color success        = Primitives.green400;
  static const Color info           = Primitives.shahidBlue;
  static const Color shimmerBase    = Primitives.shahidShimBase;
  static const Color shimmerHighlight = Primitives.shahidShimHigh;
  static const Color navBackground  = Primitives.shahidBg;
  static const Color cardScrim      = Color(0x99000000);
}

abstract final class Spacing {
  static const double xs   = Primitives.sp4;
  static const double sm   = Primitives.sp8;
  static const double md   = Primitives.sp16;
  static const double lg   = Primitives.sp24;
  static const double xl   = Primitives.sp32;
  static const double xxl  = Primitives.sp48;
  static const double page = Primitives.sp20;
}

abstract final class Radius {
  static const double card   = Primitives.r4;
  static const double chip   = Primitives.r2;
  static const double button = Primitives.r0;
  static const double sheet  = Primitives.r24;
  static const double input  = Primitives.r4;
  static const double hero   = Primitives.r0;
}

abstract final class Motion {
  static const Duration fast   = Primitives.dur100;
  static const Duration normal = Primitives.dur200;
  static const Duration slow   = Primitives.dur300;
  static const Duration page   = Primitives.dur300;
  static const Curve std       = Primitives.easeOut;
  static const Curve enter     = Curves.easeOut;
  static const Curve exit      = Curves.easeIn;
}

abstract final class Breakpoints {
  static const double mobile  = 0;
  static const double tablet  = 600;
  static const double desktop = 800;

  static bool isMobile(double width)  => width < tablet;
  static bool isTablet(double width)  => width >= tablet && width < desktop;
  static bool isDesktop(double width) => width >= desktop;

  static int seriesGridColumns(double width) {
    if (isDesktop(width)) return 6;
    if (isTablet(width))  return 4;
    return 3;
  }

  static int moviesGridColumns(double width) {
    if (isDesktop(width)) return 5;
    if (isTablet(width))  return 4;
    return 2;
  }

  static double heroHeight(double width) {
    if (isDesktop(width)) return 520;
    if (isTablet(width))  return 420;
    return 340;
  }

  static Size railCardSize(double width) {
    if (isDesktop(width)) return const Size(128, 192);
    if (isTablet(width))  return const Size(110, 165);
    return const Size(100, 150);
  }
}
