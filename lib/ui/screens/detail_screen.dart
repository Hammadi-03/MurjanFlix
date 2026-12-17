import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../bloc/detail/detail_cubit.dart';
import '../../bloc/detail/detail_state.dart';
import '../../core/config/app_config.dart';
import '../../core/di/service_locator.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens/primitives.dart';
import '../../model/movie.dart';
import '../../model/movie_credits.dart';
import '../../repository/movie_repository.dart';
import '../../repository/watchlist_repository.dart';
import '../widgets/movie_card.dart';

class DetailScreen extends StatelessWidget {
  final int movieId;
  const DetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          DetailCubit(sl<MovieRepository>(), sl<WatchlistRepository>())
            ..loadDetail(movieId),
      child: const _DetailView(),
    );
  }
}

class _DetailView extends StatelessWidget {
  const _DetailView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Primitives.shahidBg,
      body: BlocBuilder<DetailCubit, DetailState>(
        builder: (context, state) {
          if (state is DetailLoading || state is DetailInitial) {
            return const _DetailShimmer();
          }
          if (state is DetailError) {
            return Scaffold(
              backgroundColor: Primitives.shahidBg,
              appBar: AppBar(backgroundColor: Primitives.shahidBg),
              body  : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 60, color: Primitives.shahidBorder),
                    const SizedBox(height: 16),
                    Text(state.message,
                        style: const TextStyle(
                            color: Primitives.shahidTextMuted, fontSize: 14)),
                  ],
                ),
              ),
            );
          }
          if (state is DetailLoaded) {
            return _DetailContent(state: state);
          }
          return const SizedBox();
        },
      ),
    );
  }
}

class _DetailContent extends StatelessWidget {
  final DetailLoaded state;
  const _DetailContent({required this.state});

  void _launchTrailer(BuildContext context) async {
    final l10n   = AppLocalizations.of(context);
    final trailer= state.videos?.trailer;
    if (trailer == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content        : Text(l10n.detailNoTrailer),
          backgroundColor: Primitives.shahidSurfaceVar,
        ),
      );
      return;
    }
    final url = Uri.parse('${AppConfig.youtubeBase}${trailer.key}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final d       = state.details;
    final cast    = state.credits?.cast.take(10).toList() ?? [];
    final director= state.credits?.director;
    final l10n    = AppLocalizations.of(context);

    return CustomScrollView(
      slivers: [
        // Backdrop app bar
        SliverAppBar(
          expandedHeight : 400,
          pinned         : true,
          backgroundColor: Primitives.shahidBg,
          elevation      : 0,
          leading: IconButton(
            icon: const CircleAvatar(
              backgroundColor: Color(0x66000000),
              child: Icon(Icons.arrow_back,
                  color: Colors.white, size: 20),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            BlocBuilder<DetailCubit, DetailState>(
              builder: (context, state) {
                if (state is! DetailLoaded) return const SizedBox();
                return IconButton(
                  icon: CircleAvatar(
                    backgroundColor: const Color(0x66000000),
                    child: Icon(
                      state.isInWatchlist
                          ? Icons.bookmark
                          : Icons.bookmark_outline,
                      color: state.isInWatchlist
                          ? Primitives.shahidBlue
                          : Colors.white,
                      size: 20,
                    ),
                  ),
                  onPressed: () {
                    final movie = Movie(
                      id              : d.id,
                      title           : d.title,
                      originalTitle   : d.originalTitle,
                      originalLanguage: d.originalLanguage,
                      overview        : d.overview,
                      posterPath      : d.posterPath,
                      backdropPath    : d.backdropPath,
                      voteAverage     : d.voteAverage,
                      voteCount       : d.voteCount,
                      popularity      : d.popularity,
                      releaseDate     : d.releaseDate,
                      adult           : d.adult,
                      video           : d.video,
                      genreIds        : d.genres.map((g) => g.id).toList(),
                    );
                    context.read<DetailCubit>().toggleWatchlist(movie);
                  },
                );
              },
            ),
            const SizedBox(width: 8),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                d.backdropPath != null
                    ? CachedNetworkImage(
                        imageUrl: '${AppConfig.w780}${d.backdropPath}',
                        fit     : BoxFit.cover,
                      )
                    : const ColoredBox(color: Primitives.shahidSurface),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin : Alignment.topCenter,
                      end   : Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.5),
                        Primitives.shahidBg,
                      ],
                      stops: const [0.4, 0.75, 1.0],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child  : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  d.title,
                  style: const TextStyle(
                    color     : Primitives.shahidText,
                    fontSize  : 28,
                    fontWeight: FontWeight.w800,
                    height    : 1.2,
                  ),
                ),
                if (d.tagline != null && d.tagline!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    '"${d.tagline}"',
                    style: const TextStyle(
                      color     : Primitives.shahidTextMuted,
                      fontStyle : FontStyle.italic,
                      fontSize  : 13,
                    ),
                  ),
                ],
                const SizedBox(height: 14),

                // Meta chips
                Wrap(
                  spacing   : 6,
                  runSpacing: 6,
                  children  : [
                    if (d.releaseYear.isNotEmpty)
                      _MetaTag(d.releaseYear),
                    if (d.runtimeFormatted.isNotEmpty)
                      _MetaTag(d.runtimeFormatted),
                    _MetaTag(d.status),
                    ...d.genres.take(3).map(
                        (g) => _MetaTag(g.name, isGenre: true)),
                  ],
                ),
                const SizedBox(height: 16),

                // Rating
                Row(
                  children: [
                    RatingBarIndicator(
                      rating     : d.voteAverage / 2,
                      itemBuilder: (_, __) => const Icon(
                          Icons.star, color: Color(0xFFFFD700)),
                      itemCount  : 5,
                      itemSize   : 18,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '${d.voteAverage.toStringAsFixed(1)} '
                      '(${d.voteCount} ${l10n.detailVotes})',
                      style: const TextStyle(
                          color  : Primitives.shahidTextSec,
                          fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Watch Trailer button
                SizedBox(
                  width : double.infinity,
                  height: 48,
                  child : _TrailerButton(
                    label : l10n.detailWatchTrailer,
                    onTap : () => _launchTrailer(context),
                  ),
                ),
                const SizedBox(height: 24),

                // Overview
                Text(
                  l10n.detailOverview,
                  style: const TextStyle(
                    color     : Primitives.shahidText,
                    fontSize  : 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  d.overview,
                  style: const TextStyle(
                    color     : Primitives.shahidTextSec,
                    fontSize  : 14,
                    height    : 1.6,
                  ),
                ),
                const SizedBox(height: 24),

                if (director != null) ...[
                  _InfoRow(l10n.detailDirector, director.name),
                  const SizedBox(height: 8),
                ],
                if (d.budget > 0)
                  _InfoRow(l10n.detailBudget,
                      '\$${_fmt(d.budget)}'),
                if (d.revenue > 0) ...[
                  const SizedBox(height: 6),
                  _InfoRow(l10n.detailRevenue,
                      '\$${_fmt(d.revenue)}'),
                ],
                const SizedBox(height: 24),

                // Cast
                if (cast.isNotEmpty) ...[
                  Text(
                    l10n.detailCast,
                    style: const TextStyle(
                      color     : Primitives.shahidText,
                      fontSize  : 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 130,
                    child : ListView.separated(
                      scrollDirection : Axis.horizontal,
                      itemCount       : cast.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: 12),
                      itemBuilder     : (_, i) =>
                          _CastItem(cast: cast[i]),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // Similar
                if (state.similar.isNotEmpty) ...[
                  Text(
                    l10n.detailSimilar,
                    style: const TextStyle(
                      color     : Primitives.shahidText,
                      fontSize  : 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 240,
                    child : ListView.separated(
                      scrollDirection : Axis.horizontal,
                      itemCount       : state.similar.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: 10),
                      itemBuilder     : (_, i) =>
                          MovieCard(movie: state.similar[i]),
                    ),
                  ),
                ],
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _fmt(int amount) {
    if (amount >= 1000000000) {
      return '${(amount / 1e9).toStringAsFixed(2)}B';
    } else if (amount >= 1000000) {
      return '${(amount / 1e6).toStringAsFixed(1)}M';
    }
    return amount.toString();
  }
}

// ── Trailer button with hover ─────────────────────────────────────────────────
class _TrailerButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _TrailerButton({required this.label, required this.onTap});

  @override
  State<_TrailerButton> createState() => _TrailerButtonState();
}

class _TrailerButtonState extends State<_TrailerButton> {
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
          color    : _hovered
              ? Primitives.shahidBlueDark
              : Primitives.shahidBlue,
          alignment: Alignment.center,
          child    : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.play_circle_outline,
                  color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: const TextStyle(
                  color     : Colors.white,
                  fontSize  : 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaTag extends StatelessWidget {
  final String label;
  final bool isGenre;
  const _MetaTag(this.label, {this.isGenre = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding   : const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color : isGenre
            ? Primitives.shahidBlue.withValues(alpha: 0.15)
            : Primitives.shahidSurfaceVar,
        border: Border.all(
          color: isGenre
              ? Primitives.shahidBlue.withValues(alpha: 0.4)
              : Primitives.shahidBorder,
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        label,
        style: TextStyle(
          color     : isGenre
              ? Primitives.shahidBlue
              : Primitives.shahidTextSec,
          fontSize  : 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(
                color: Primitives.shahidTextMuted, fontSize: 13),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
                color: Primitives.shahidText, fontSize: 13),
          ),
        ),
      ],
    );
  }
}

class _CastItem extends StatelessWidget {
  final CastMember cast;
  const _CastItem({required this.cast});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      child: Column(
        children: [
          ClipOval(
            child: cast.profilePath != null
                ? CachedNetworkImage(
                    imageUrl: '${AppConfig.w500}${cast.profilePath}',
                    width   : 70,
                    height  : 70,
                    fit     : BoxFit.cover,
                  )
                : Container(
                    width : 70,
                    height: 70,
                    color : Primitives.shahidSurfaceVar,
                    child : const Icon(Icons.person,
                        color: Primitives.shahidBorder),
                  ),
          ),
          const SizedBox(height: 6),
          Text(
            cast.name,
            maxLines : 2,
            textAlign: TextAlign.center,
            style    : const TextStyle(
                fontSize: 11, color: Primitives.shahidText),
          ),
          Text(
            cast.character,
            maxLines : 1,
            textAlign: TextAlign.center,
            overflow : TextOverflow.ellipsis,
            style    : const TextStyle(
                fontSize: 10, color: Primitives.shahidTextMuted),
          ),
        ],
      ),
    );
  }
}

class _DetailShimmer extends StatelessWidget {
  const _DetailShimmer();

  @override
  Widget build(BuildContext context) {
    return const CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight : 400,
          pinned         : true,
          backgroundColor: Primitives.shahidBg,
        ),
        SliverToBoxAdapter(child: SizedBox(height: 400)),
      ],
    );
  }
}
