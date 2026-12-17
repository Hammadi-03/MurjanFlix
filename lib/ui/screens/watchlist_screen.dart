import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/watchlist/watchlist_cubit.dart';
import '../../bloc/watchlist/watchlist_state.dart';
import '../../core/config/app_config.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens/primitives.dart';
import '../../model/movie.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});
  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  @override
  void initState() {
    super.initState();
    context.read<WatchlistCubit>().loadWatchlist();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Primitives.shahidBg,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
            child  : Text(
              l10n.watchlistTitle,
              style: const TextStyle(
                color     : Primitives.shahidText,
                fontSize  : 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<WatchlistCubit, WatchlistState>(
              builder: (context, state) {
                if (state is WatchlistLoaded) {
                  if (state.movies.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.bookmark_outline,
                              size: 72, color: Primitives.shahidBorder),
                          const SizedBox(height: 20),
                          Text(l10n.watchlistEmpty,
                              style: const TextStyle(
                                color     : Primitives.shahidText,
                                fontSize  : 18,
                                fontWeight: FontWeight.w700,
                              )),
                          const SizedBox(height: 8),
                          Text(l10n.watchlistEmptyHint,
                              textAlign: TextAlign.center,
                              style    : const TextStyle(
                                color   : Primitives.shahidTextMuted,
                                height  : 1.5,
                                fontSize: 14,
                              )),
                          const SizedBox(height: 24),
                          _ShahidBtn(
                            label: l10n.watchlistDiscover,
                            onTap: () => context.go('/discover'),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    padding    : const EdgeInsets.all(16),
                    itemCount  : state.movies.length,
                    itemBuilder: (ctx, i) =>
                        _WatchlistItem(movie: state.movies[i]),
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

class _ShahidBtn extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _ShahidBtn({required this.label, required this.onTap});
  @override
  State<_ShahidBtn> createState() => _ShahidBtnState();
}
class _ShahidBtnState extends State<_ShahidBtn> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit : (_) => setState(() => _h = false),
      cursor : SystemMouseCursors.click,
      child  : GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration : const Duration(milliseconds: 150),
          height   : 44,
          padding  : const EdgeInsets.symmetric(horizontal: 24),
          color    : _h ? Primitives.shahidBlueDark : Primitives.shahidBlue,
          alignment: Alignment.center,
          child    : Text(widget.label,
              style: const TextStyle(
                color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}

class _WatchlistItem extends StatelessWidget {
  final Movie movie;
  const _WatchlistItem({required this.movie});
  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key       : ValueKey(movie.id),
      direction : DismissDirection.endToStart,
      background: Container(
        alignment : Alignment.centerRight,
        padding   : const EdgeInsets.only(right: 20),
        margin    : const EdgeInsets.only(bottom: 10),
        color     : const Color(0xFF7F1D1D),
        child     : const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) =>
          context.read<WatchlistCubit>().removeMovie(movie.id),
      child: GestureDetector(
        onTap: () => context.push('/movie/${movie.id}'),
        child: Container(
          margin    : const EdgeInsets.only(bottom: 10),
          padding   : const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color : Primitives.shahidSurface,
            border: Border.all(color: Primitives.shahidBorder, width: 0.5),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child       : movie.posterPath != null
                    ? CachedNetworkImage(
                        imageUrl: '${AppConfig.w500}${movie.posterPath}',
                        width: 56, height: 84, fit: BoxFit.cover)
                    : Container(
                        width: 56, height: 84,
                        color: Primitives.shahidSurfaceVar,
                        child: const Icon(Icons.movie_outlined,
                            color: Primitives.shahidBorder)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(movie.title,
                        style: const TextStyle(
                          color: Primitives.shahidText,
                          fontSize: 14, fontWeight: FontWeight.w600),
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    if (movie.releaseYear.isNotEmpty)
                      Text(movie.releaseYear,
                          style: const TextStyle(
                              color: Primitives.shahidTextMuted, fontSize: 12)),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.star, size: 12, color: Color(0xFFFFD700)),
                      const SizedBox(width: 4),
                      Text(movie.voteAverage.toStringAsFixed(1),
                          style: const TextStyle(
                              fontSize: 12, color: Primitives.shahidTextSec)),
                    ]),
                  ],
                ),
              ),
              IconButton(
                icon     : const Icon(Icons.bookmark, color: Primitives.shahidBlue),
                onPressed: () =>
                    context.read<WatchlistCubit>().removeMovie(movie.id),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
