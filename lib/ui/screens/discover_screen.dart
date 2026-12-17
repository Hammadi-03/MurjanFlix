import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../bloc/discover/discover_cubit.dart';
import '../../bloc/discover/discover_state.dart';
import '../../core/config/app_config.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens/primitives.dart';
import '../../model/movie.dart';
import '../widgets/shimmer_loading.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _searchCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<DiscoverCubit>().loadPopular();
    _scrollCtrl.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollCtrl.position.pixels >=
        _scrollCtrl.position.maxScrollExtent - 300) {
      context.read<DiscoverCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Primitives.shahidBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page title
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
            child: Text(
              l10n.discoverTitle,
              style: const TextStyle(
                color: Primitives.shahidText,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (q) => context.read<DiscoverCubit>().searchMovies(q),
              style: const TextStyle(color: Primitives.shahidText, fontSize: 14),
              decoration: InputDecoration(
                hintText: l10n.discoverSearchHint,
                hintStyle: const TextStyle(
                    color: Primitives.shahidTextMuted, fontSize: 14),
                prefixIcon: const Icon(Icons.search,
                    color: Primitives.shahidTextMuted, size: 20),
                suffixIcon: const Icon(Icons.tune,
                    color: Primitives.shahidTextMuted, size: 20),
                filled: true,
                fillColor: Primitives.shahidSurfaceVar,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(
                      color: Primitives.shahidBlue, width: 1.5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
              ),
            ),
          ),
          // Content
          Expanded(
            child: BlocBuilder<DiscoverCubit, DiscoverState>(
              builder: (context, state) {
                if (state is DiscoverLoading) {
                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.65,
                    ),
                    itemCount: 12,
                    itemBuilder: (_, __) => const ShimmerLoading(
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  );
                }
                if (state is DiscoverError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline,
                            size: 50, color: Primitives.shahidBorder),
                        const SizedBox(height: 12),
                        Text(state.message,
                            style: const TextStyle(
                                color: Primitives.shahidTextMuted,
                                fontSize: 14)),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () =>
                              context.read<DiscoverCubit>().loadPopular(),
                          style: FilledButton.styleFrom(
                            backgroundColor: Primitives.shahidBlue,
                            shape: const RoundedRectangleBorder(),
                          ),
                          child: Text(l10n.retry),
                        ),
                      ],
                    ),
                  );
                }
                if (state is DiscoverLoaded) {
                  return Column(
                    children: [
                      // Genre chips
                      if (state.genres.isNotEmpty)
                        SizedBox(
                          height: 44,
                          child: ListView.separated(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 6),
                            scrollDirection: Axis.horizontal,
                            itemCount: state.genres.length + 1,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 6),
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                final selected = state.activeGenreId == null &&
                                    state.activeQuery == null;
                                return _GenreChip(
                                  label: l10n.genreAll,
                                  selected: selected,
                                  onTap: () {
                                    _searchCtrl.clear();
                                    context
                                        .read<DiscoverCubit>()
                                        .loadPopular();
                                  },
                                );
                              }
                              final genre = state.genres[index - 1];
                              return _GenreChip(
                                label: genre.name,
                                selected: state.activeGenreId == genre.id,
                                onTap: () {
                                  _searchCtrl.clear();
                                  context
                                      .read<DiscoverCubit>()
                                      .loadByGenre(genre.id);
                                },
                              );
                            },
                          ),
                        ),
                      // Grid
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final cols = constraints.maxWidth > 900
                                ? 6
                                : constraints.maxWidth > 600
                                    ? 4
                                    : 3;
                            return GridView.builder(
                              controller: _scrollCtrl,
                              padding: const EdgeInsets.all(16),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: cols,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 14,
                                childAspectRatio: 0.6,
                              ),
                              itemCount: state.movies.length +
                                  (state.hasMore ? 1 : 0),
                              itemBuilder: (context, i) {
                                if (i == state.movies.length) {
                                  return const Center(
                                    child: CircularProgressIndicator(
                                        color: Primitives.shahidBlue,
                                        strokeWidth: 2),
                                  );
                                }
                                return _GridItem(movie: state.movies[i]);
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Genre chip ────────────────────────────────────────────────────────────────
class _GenreChip extends StatefulWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _GenreChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  @override
  State<_GenreChip> createState() => _GenreChipState();
}

class _GenreChipState extends State<_GenreChip> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: widget.selected
                ? Primitives.shahidBlue
                : (_hovered
                    ? Primitives.shahidBorder
                    : Primitives.shahidSurfaceVar),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: widget.selected ? Colors.white : Primitives.shahidTextSec,
              fontSize: 12,
              fontWeight:
                  widget.selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Grid item ─────────────────────────────────────────────────────────────────
class _GridItem extends StatefulWidget {
  final Movie movie;
  const _GridItem({required this.movie});
  @override
  State<_GridItem> createState() => _GridItemState();
}

class _GridItemState extends State<_GridItem> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.push('/movie/${widget.movie.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: _hovered
                        ? Primitives.shahidBlue
                        : Colors.transparent,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: widget.movie.posterPath != null
                    ? CachedNetworkImage(
                        imageUrl:
                            '${AppConfig.w500}${widget.movie.posterPath}',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorWidget: (_, __, ___) =>
                            const ColoredBox(color: Primitives.shahidSurface),
                      )
                    : const ColoredBox(color: Primitives.shahidSurface),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 11, color: Primitives.shahidTextSec),
            ),
          ],
        ),
      ),
    );
  }
}
