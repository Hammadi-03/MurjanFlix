# MurjanFlix — New Folder Structure
# Generated as part of the UI/UX redesign.
# Source-of-truth for the feature-first, layered architecture.

lib/
├── main.dart                        # Original entry (kept for safety)
├── main_new.dart                    # New Riverpod + go_router entry
│
├── core/
│   ├── theme/
│   │   ├── tokens/
│   │   │   ├── primitives.dart      # Raw design values (never use in widgets)
│   │   │   └── semantic.dart        # Named roles + breakpoints + motion
│   │   ├── murjanflix_theme_extension.dart  # ThemeExtension + BuildContext.mfx
│   │   └── app_theme.dart           # ThemeData builder (light + dark)
│   │
│   ├── l10n/
│   │   ├── app_en.arb               # English strings
│   │   ├── app_ar.arb               # Arabic (RTL)
│   │   ├── app_fr.arb               # French
│   │   ├── app_id.arb               # Indonesian
│   │   ├── locale_provider.dart     # Riverpod notifier + SharedPrefs persistence
│   │   ├── rtl_helper.dart          # RTL context extensions + MirroredIcon
│   │   └── generated/               # flutter gen-l10n output (gitignored raw)
│   │       └── app_localizations.dart
│   │
│   ├── config/
│   ├── di/
│   ├── error/
│   └── network/
│
├── router/
│   └── app_router_new.dart          # go_router + route names
│
├── features/                        # One folder per vertical feature slice
│   ├── home/
│   │   └── providers/home_providers.dart
│   ├── tv_shows/
│   │   └── providers/tv_shows_providers.dart
│   ├── detail/
│   │   └── providers/detail_providers.dart
│   ├── my_list/
│   │   └── providers/my_list_providers.dart
│   └── search/
│       └── providers/search_providers.dart
│
└── ui/
    ├── shell/
    │   ├── app_shell.dart           # Responsive nav shell (mobile/tablet/desktop)
    │   └── widgets/
    │       ├── murjanflix_top_nav.dart      # Desktop sticky nav bar
    │       ├── murjanflix_bottom_nav.dart   # Mobile bottom nav
    │       └── murjanflix_rail_nav.dart     # Tablet rail nav
    │
    ├── screens/
    │   ├── home/home_screen.dart
    │   ├── tv_shows/tv_shows_screen.dart
    │   ├── detail/series_detail_screen.dart
    │   ├── auth/sign_in_screen.dart
    │   ├── search/search_screen.dart
    │   ├── my_list/my_list_screen.dart
    │   └── stub_screens.dart        # Movies, LiveTV, Profile stubs
    │
    └── widgets/                     # Shared, reusable, stateless widgets
        ├── hero_banner.dart         # Full-bleed hero with scrim + CTA
        ├── content_rail.dart        # Horizontal card rail + loading state
        ├── media_card.dart          # Poster card with hover + progress
        ├── skeleton_card.dart       # Shimmer placeholders
        └── genre_filter_bar.dart    # Horizontal chip genre filter

# Layer rules (enforced by lints / architecture tests):
# features/* → may import ui/widgets, core/*  (no cross-feature imports)
# ui/*        → may import features (providers), core/*, but NOT repository/*
# core/*      → no imports from ui or features
