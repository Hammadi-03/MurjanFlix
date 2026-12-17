import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../core/config/app_config.dart';
import '../../core/theme/tokens/primitives.dart';
import '../../model/movie.dart';

class MovieCard extends StatefulWidget {
  final Movie movie;
  final double width;
  final double height;

  const MovieCard({
    super.key,
    required this.movie,
    this.width  = 140,
    this.height = 210,
  });

  @override
  State<MovieCard> createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard>
    with SingleTickerProviderStateMixin {
  bool _hovered = false;
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync   : this,
      duration: const Duration(milliseconds: 200),
    );
    _scale = Tween<double>(begin: 1.0, end: 1.06)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _onEnter(_) { setState(() => _hovered = true);  _ctrl.forward(); }
  void _onExit(_)  { setState(() => _hovered = false); _ctrl.reverse(); }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _onEnter,
      onExit : _onExit,
      cursor : SystemMouseCursors.click,
      child  : GestureDetector(
        onTap: () => context.push('/movie/${widget.movie.id}'),
        child: SizedBox(
          width: widget.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [

              // ── Poster — ClipRect keeps scale animation from overflowing ──
              ClipRect(
                child: SizedBox(
                  width : widget.width,
                  height: widget.height,
                  child : ScaleTransition(
                    scale: _scale,
                    child: Container(
                      width       : widget.width,
                      height      : widget.height,
                      clipBehavior: Clip.antiAlias,
                      decoration  : BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: _hovered
                              ? Primitives.shahidBlue.withValues(alpha: 0.6)
                              : Colors.transparent,
                          width: 1.5,
                        ),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Image
                          widget.movie.posterPath != null
                              ? CachedNetworkImage(
                                  imageUrl: '${AppConfig.w500}${widget.movie.posterPath}',
                                  fit     : BoxFit.cover,
                                  errorWidget: (_, __, ___) => const _NoImg(),
                                )
                              : const _NoImg(),

                          // Hover bottom overlay — rating
                          AnimatedOpacity(
                            opacity : _hovered ? 1.0 : 0.0,
                            duration: const Duration(milliseconds: 160),
                            child   : Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin : Alignment.topCenter,
                                  end   : Alignment.bottomCenter,
                                  colors: [Color(0x00000000), Color(0xCC000000)],
                                  stops : [0.5, 1.0],
                                ),
                              ),
                              alignment: Alignment.bottomLeft,
                              padding  : const EdgeInsets.all(8),
                              child    : Row(
                                children: [
                                  const Icon(Icons.star,
                                      size: 11, color: Color(0xFFFFD700)),
                                  const SizedBox(width: 3),
                                  Text(
                                    widget.movie.voteAverage.toStringAsFixed(1),
                                    style: const TextStyle(
                                      color     : Colors.white,
                                      fontSize  : 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Hover center — play icon
                          AnimatedOpacity(
                            opacity : _hovered ? 1.0 : 0.0,
                            duration: const Duration(milliseconds: 160),
                            child   : Center(
                              child: Container(
                                width : 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color : Colors.white.withValues(alpha: 0.15),
                                  shape : BoxShape.circle,
                                  border: Border.all(
                                      color: Colors.white.withValues(alpha: 0.6)),
                                ),
                                child: const Icon(Icons.play_arrow,
                                    color: Colors.white, size: 22),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 7),

              // ── Title ─────────────────────────────────────────────────────
              Text(
                widget.movie.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style   : const TextStyle(
                  color     : Primitives.shahidTextSec,
                  fontSize  : 12,
                  fontWeight: FontWeight.w500,
                  height    : 1.3,
                ),
              ),

              const SizedBox(height: 2),

              // ── Year ──────────────────────────────────────────────────────
              if (widget.movie.releaseYear.isNotEmpty)
                Text(
                  widget.movie.releaseYear,
                  style: const TextStyle(
                    color   : Primitives.shahidTextMuted,
                    fontSize: 11,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoImg extends StatelessWidget {
  const _NoImg();
  @override
  Widget build(BuildContext context) => const ColoredBox(
    color: Primitives.shahidSurface,
    child: Center(
      child: Icon(Icons.movie_outlined,
          color: Primitives.shahidBorder, size: 32),
    ),
  );
}
