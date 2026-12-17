import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../core/config/app_config.dart';
import '../../core/theme/tokens/primitives.dart';
import '../../model/movie.dart';

// Conditional import: web gets the real iframe, all others get a no-op stub
import '../../core/platform/youtube_iframe_stub.dart'
    if (dart.library.html) '../../core/platform/youtube_iframe_web.dart';

/// Full-bleed hero banner.
/// On web: embeds a muted autoplay YouTube iframe as background.
/// On other platforms: shows the backdrop image.
class FeaturedMovieBanner extends StatefulWidget {
  final Movie movie;
  final String? heroTrailerKey;

  const FeaturedMovieBanner({
    super.key,
    required this.movie,
    this.heroTrailerKey,
  });

  @override
  State<FeaturedMovieBanner> createState() => _FeaturedMovieBannerState();
}

class _FeaturedMovieBannerState extends State<FeaturedMovieBanner> {
  bool _muted = true;
  bool _iframeReady = false;

  @override
  void initState() {
    super.initState();
    if (widget.heroTrailerKey != null) {
      // Give the iframe a moment to start, then fade it in
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _iframeReady = true);
      });
    }
  }

  @override
  void didUpdateWidget(FeaturedMovieBanner old) {
    super.didUpdateWidget(old);
    if (old.heroTrailerKey != widget.heroTrailerKey ||
        old.movie.id != widget.movie.id) {
      setState(() => _iframeReady = false);
      if (widget.heroTrailerKey != null) {
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) setState(() => _iframeReady = true);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final w      = MediaQuery.sizeOf(context).width;
    final isWide = w >= 800;
    final height = isWide ? 540.0 : 360.0;
    final hasVideo = widget.heroTrailerKey != null &&
        widget.heroTrailerKey!.isNotEmpty;

    return GestureDetector(
      onTap: () => context.push('/movie/${widget.movie.id}'),
      child: SizedBox(
        width : double.infinity,
        height: height,
        child : Stack(
          fit: StackFit.expand,
          children: [

            // ── 1. Backdrop image — always rendered ─────────────────────────
            widget.movie.backdropPath != null
                ? CachedNetworkImage(
                    imageUrl   : '${AppConfig.w780}${widget.movie.backdropPath}',
                    fit        : BoxFit.cover,
                    errorWidget: (_, __, ___) =>
                        const ColoredBox(color: Primitives.shahidSurface),
                  )
                : const ColoredBox(color: Primitives.shahidSurface),

            // ── 2. YouTube iframe — web only, fades in after 2 s ────────────
            if (hasVideo)
              AnimatedOpacity(
                opacity : _iframeReady ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 1000),
                child   : buildYoutubeIframe(
                  widget.heroTrailerKey!,
                  w,
                  height,
                ),
              ),

            // ── 3. Bottom gradient ──────────────────────────────────────────
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin : Alignment.topCenter,
                  end   : Alignment.bottomCenter,
                  colors: [
                    Color(0x00181D25),
                    Color(0x44181D25),
                    Color(0xCC181D25),
                    Color(0xFF181D25),
                  ],
                  stops: [0.0, 0.40, 0.72, 1.0],
                ),
              ),
            ),

            // ── 4. Left fade ────────────────────────────────────────────────
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin : Alignment.centerRight,
                  end   : Alignment.centerLeft,
                  colors: [Color(0x00181D25), Color(0x99181D25)],
                  stops : [0.5, 1.0],
                ),
              ),
            ),

            // ── 5. Content ──────────────────────────────────────────────────
            Positioned(
              bottom: 36,
              left  : isWide ? 32 : 20,
              right : isWide ? 160 : 24,
              child : _BannerContent(movie: widget.movie, isWide: isWide),
            ),

            // ── 6. Mute / unmute button ─────────────────────────────────────
            if (hasVideo && _iframeReady)
              Positioned(
                top  : 16,
                right: 16,
                child: _MuteButton(
                  muted   : _muted,
                  videoKey: widget.heroTrailerKey!,
                  onToggle: () => setState(() => _muted = !_muted),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Mute button ───────────────────────────────────────────────────────────────
class _MuteButton extends StatefulWidget {
  final bool muted;
  final String videoKey;
  final VoidCallback onToggle;
  const _MuteButton({
    required this.muted,
    required this.videoKey,
    required this.onToggle,
  });
  @override
  State<_MuteButton> createState() => _MuteButtonState();
}

class _MuteButtonState extends State<_MuteButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit : (_) => setState(() => _hovered = false),
      cursor : SystemMouseCursors.click,
      child  : GestureDetector(
        onTap: widget.onToggle,
        child: AnimatedContainer(
          duration  : const Duration(milliseconds: 150),
          width     : 36,
          height    : 36,
          decoration: BoxDecoration(
            shape : BoxShape.circle,
            color : _hovered
                ? Colors.white.withValues(alpha: 0.25)
                : Colors.black.withValues(alpha: 0.50),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.6),
              width: 1,
            ),
          ),
          child: Icon(
            widget.muted ? Icons.volume_off : Icons.volume_up,
            color: Colors.white,
            size : 18,
          ),
        ),
      ),
    );
  }
}

// ── Banner content ────────────────────────────────────────────────────────────
class _BannerContent extends StatelessWidget {
  final Movie movie;
  final bool isWide;
  const _BannerContent({required this.movie, required this.isWide});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize      : MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          color  : Primitives.shahidBlue,
          child  : const Text(
            'TRENDING',
            style: TextStyle(
              color        : Colors.white,
              fontSize     : 10,
              fontWeight   : FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          movie.title,
          maxLines : 2,
          overflow : TextOverflow.ellipsis,
          style    : TextStyle(
            color        : Primitives.shahidText,
            fontSize     : isWide ? 38 : 26,
            fontWeight   : FontWeight.w900,
            height       : 1.1,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            if (movie.releaseYear.isNotEmpty) ...[
              _Pill(movie.releaseYear),
              const SizedBox(width: 6),
            ],
            _Pill('★ ${movie.voteAverage.toStringAsFixed(1)}'),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            _HeroBtn(
              label : '▶  Play',
              filled: true,
              onTap : () => context.push('/movie/${movie.id}'),
            ),
            const SizedBox(width: 10),
            _HeroBtn(
              label : 'More Info',
              filled: false,
              onTap : () => context.push('/movie/${movie.id}'),
            ),
          ],
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill(this.text);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding   : const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color       : const Color(0x26FFFFFF),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color     : Colors.white,
          fontSize  : 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _HeroBtn extends StatefulWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;
  const _HeroBtn({
    required this.label,
    required this.filled,
    required this.onTap,
  });
  @override
  State<_HeroBtn> createState() => _HeroBtnState();
}

class _HeroBtnState extends State<_HeroBtn> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    final Color bg = widget.filled
        ? (_hovered ? const Color(0xFFE2E8F0) : Colors.white)
        : (_hovered ? const Color(0x33FFFFFF) : const Color(0x1AFFFFFF));
    final Color fg = widget.filled ? Colors.black : Colors.white;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit : (_) => setState(() => _hovered = false),
      cursor : SystemMouseCursors.click,
      child  : GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration : const Duration(milliseconds: 150),
          height   : 44,
          padding  : const EdgeInsets.symmetric(horizontal: 22),
          decoration: BoxDecoration(
            color : bg,
            border: widget.filled
                ? null
                : Border.all(
                    color: Colors.white.withValues(alpha: 0.6),
                    width: 1),
          ),
          alignment: Alignment.center,
          child    : Text(
            widget.label,
            style: TextStyle(
              color        : fg,
              fontSize     : 14,
              fontWeight   : FontWeight.w700,
              letterSpacing: 0.1,
            ),
          ),
        ),
      ),
    );
  }
}
