import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/home/home_cubit.dart';
import '../../bloc/home/home_state.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens/primitives.dart';
import '../widgets/featured_banner.dart';
import '../widgets/movie_section.dart';
import '../widgets/shimmer_loading.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().loadHome();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading || state is HomeInitial) {
          return const HomeShimmer();
        }
        if (state is HomeError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wifi_off,
                    size: 56, color: Primitives.shahidBorder),
                const SizedBox(height: 16),
                Text(
                  state.message,
                  style: const TextStyle(
                      color: Primitives.shahidTextMuted, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                _ShahidFilledButton(
                  label: l10n.retry,
                  onTap: () => context.read<HomeCubit>().loadHome(),
                ),
              ],
            ),
          );
        }
        if (state is HomeLoaded) {
          return RefreshIndicator(
            color    : Primitives.shahidBlue,
            onRefresh: () => context.read<HomeCubit>().loadHome(),
            child    : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero — video if trailer available, image fallback
                  if (state.trending.isNotEmpty)
                    FeaturedMovieBanner(
                      movie          : state.trending.first,
                      heroTrailerKey : state.heroTrailerKey,
                    ),
                  const SizedBox(height: 28),

                  if (state.nowPlaying.isNotEmpty)
                    MovieSection(
                      title   : l10n.sectionNowPlaying,
                      movies  : state.nowPlaying,
                      onSeeAll: () => context.go('/discover'),
                    ),
                  const SizedBox(height: 28),

                  if (state.popular.isNotEmpty)
                    MovieSection(
                      title   : l10n.sectionPopular,
                      movies  : state.popular,
                      onSeeAll: () => context.go('/discover'),
                    ),
                  const SizedBox(height: 28),

                  if (state.trending.length > 1)
                    MovieSection(
                      title   : l10n.sectionTrending,
                      movies  : state.trending.skip(1).toList(),
                      onSeeAll: () => context.go('/discover'),
                    ),
                  const SizedBox(height: 28),

                  if (state.topRated.isNotEmpty)
                    MovieSection(
                      title   : l10n.sectionTopRated,
                      movies  : state.topRated,
                      onSeeAll: () => context.go('/discover'),
                    ),
                  const SizedBox(height: 28),

                  if (state.upcoming.isNotEmpty)
                    MovieSection(
                      title   : l10n.sectionUpcoming,
                      movies  : state.upcoming,
                      onSeeAll: () => context.go('/discover'),
                    ),

                  const SizedBox(height: 48),
                ],
              ),
            ),
          );
        }
        return const SizedBox();
      },
    );
  }
}

// ── Filled button ─────────────────────────────────────────────────────────────
class _ShahidFilledButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _ShahidFilledButton({required this.label, required this.onTap});

  @override
  State<_ShahidFilledButton> createState() => _ShahidFilledButtonState();
}

class _ShahidFilledButtonState extends State<_ShahidFilledButton> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit : (_) => setState(() => _hovered = false),
      cursor : SystemMouseCursors.click,
      child  : GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration : const Duration(milliseconds: 150),
          height   : 44,
          padding  : const EdgeInsets.symmetric(horizontal: 28),
          color    : _hovered
              ? Primitives.shahidBlueDark
              : Primitives.shahidBlue,
          alignment: Alignment.center,
          child    : Text(
            widget.label,
            style: const TextStyle(
              color     : Colors.white,
              fontSize  : 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
