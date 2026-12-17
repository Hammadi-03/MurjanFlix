// ─── MurjanFlix Design Tokens – Primitive Layer ───────────────────────────
import 'package:flutter/material.dart';

abstract final class Primitives {
  // ── Coral-gold brand spectrum ─────────────────────────────────────────────
  static const Color coral100 = Color(0xFFFFEDE8);
  static const Color coral200 = Color(0xFFFFBFAD);
  static const Color coral300 = Color(0xFFFF8F70);
  static const Color coral400 = Color(0xFFFF6040);
  static const Color coral500 = Color(0xFFE8431A);
  static const Color coral600 = Color(0xFFBF3515);
  static const Color coral700 = Color(0xFF8F2710);

  static const Color gold100 = Color(0xFFFFF8E1);
  static const Color gold300 = Color(0xFFFFD54F);
  static const Color gold500 = Color(0xFFFFB300);
  static const Color gold700 = Color(0xFFF57F17);

  // ── Shahid palette ────────────────────────────────────────────────────────
  static const Color shahidBg        = Color(0xFF181D25);
  static const Color shahidSurface   = Color(0xFF1E2530);
  static const Color shahidSurfaceVar= Color(0xFF242B36);
  static const Color shahidBorder    = Color(0xFF2A3344);
  static const Color shahidBlue      = Color(0xFF3B82F6);
  static const Color shahidBlueDark  = Color(0xFF2563EB);
  static const Color shahidText      = Color(0xFFFFFFFF);
  static const Color shahidTextSec   = Color(0xFFB0B8C8);
  static const Color shahidTextMuted = Color(0xFF6B7A90);
  // 80% opacity nav — not const-able as Color directly, use withValues at runtime
  static const Color shahidShimBase  = Color(0xFF1E2530);
  static const Color shahidShimHigh  = Color(0xFF2D3748);

  // ── Neutrals ──────────────────────────────────────────────────────────────
  static const Color neutral000 = Color(0xFFFFFFFF);
  static const Color neutral50  = Color(0xFFF8F8F8);
  static const Color neutral100 = Color(0xFFF0F0F0);
  static const Color neutral150 = Color(0xFFE0E0E0);
  static const Color neutral200 = Color(0xFFBDBDBD);
  static const Color neutral400 = Color(0xFF757575);
  static const Color neutral600 = Color(0xFF424242);
  static const Color neutral700 = Color(0xFF2E2E2E);
  static const Color neutral800 = Color(0xFF1E1E1E);
  static const Color neutral850 = Color(0xFF161616);
  static const Color neutral900 = Color(0xFF0D0D0D);
  static const Color neutral950 = Color(0xFF080808);

  // ── Semantic status ────────────────────────────────────────────────────────
  static const Color green400 = Color(0xFF4CAF50);
  static const Color red400   = Color(0xFFF44336);
  static const Color blue400  = Color(0xFF2196F3);

  // ── Typography scale ──────────────────────────────────────────────────────
  static const double fs10 = 10;
  static const double fs12 = 12;
  static const double fs13 = 13;
  static const double fs14 = 14;
  static const double fs16 = 16;
  static const double fs18 = 18;
  static const double fs20 = 20;
  static const double fs24 = 24;
  static const double fs28 = 28;
  static const double fs32 = 32;
  static const double fs36 = 36;
  static const double fs40 = 40;
  static const double fs48 = 48;

  // ── Spacing ───────────────────────────────────────────────────────────────
  static const double sp2  = 2;
  static const double sp4  = 4;
  static const double sp6  = 6;
  static const double sp8  = 8;
  static const double sp10 = 10;
  static const double sp12 = 12;
  static const double sp16 = 16;
  static const double sp20 = 20;
  static const double sp24 = 24;
  static const double sp32 = 32;
  static const double sp40 = 40;
  static const double sp48 = 48;
  static const double sp56 = 56;
  static const double sp64 = 64;

  // ── Radii ─────────────────────────────────────────────────────────────────
  static const double r0   = 0;
  static const double r2   = 2;
  static const double r4   = 4;
  static const double r8   = 8;
  static const double r12  = 12;
  static const double r16  = 16;
  static const double r24  = 24;
  static const double r999 = 999;

  // ── Elevation ─────────────────────────────────────────────────────────────
  static const double elev0 = 0;
  static const double elev1 = 1;
  static const double elev4 = 4;
  static const double elev8 = 8;

  // ── Motion ────────────────────────────────────────────────────────────────
  static const Duration dur100 = Duration(milliseconds: 100);
  static const Duration dur200 = Duration(milliseconds: 200);
  static const Duration dur300 = Duration(milliseconds: 300);
  static const Duration dur500 = Duration(milliseconds: 500);
  static const Curve easeOut   = Curves.easeOut;
  static const Curve easeInOut = Curves.easeInOut;
  static const Curve spring    = Curves.elasticOut;
}
