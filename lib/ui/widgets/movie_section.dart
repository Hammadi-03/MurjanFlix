import 'package:flutter/material.dart';
import '../../core/theme/tokens/primitives.dart';
import '../../model/movie.dart';
import 'movie_card.dart';

/// Horizontal movie rail — Shahid style.
/// Desktop: hover arrows appear at left/right edges.
/// Title has animated blue bar on left; "See all" chevron on right.
class MovieSection extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final VoidCallback? onSeeAll;

  const MovieSection({
    super.key,
    required this.title,
    required this.movies,
    this.onSeeAll,
  });

  /// Strip emoji prefix from l10n strings like "🎬 Now Playing"
  static String _clean(String s) {
    final idx = s.codeUnits.indexWhere(
      (c) => (c >= 65 && c <= 90) || (c >= 97 && c <= 122),
    );
    return idx > 0 ? s.substring(idx).trim() : s;
  }

  @override
  Widget build(BuildContext context) {
    return _SectionBody(
      title  : _clean(title),
      movies : movies,
      onSeeAll: onSeeAll,
    );
  }
}

class _SectionBody extends StatefulWidget {
  final String title;
  final List<Movie> movies;
  final VoidCallback? onSeeAll;
  const _SectionBody({
    required this.title,
    required this.movies,
    this.onSeeAll,
  });
  @override
  State<_SectionBody> createState() => _SectionBodyState();
}

class _SectionBodyState extends State<_SectionBody> {
  final _scrollCtrl = ScrollController();
  bool _hovering    = false;

  static const double _cardW   = 140;
  static const double _cardH   = 210;
  static const double _gap     = 10;
  static const double _padH    = 24;
  // poster + gap(7) + title 2 lines(32) + gap(2) + year(14) + bottom padding(5)
  static const double _rowH    = _cardH + 60;

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _scrollBy(double delta) {
    _scrollCtrl.animateTo(
      (_scrollCtrl.offset + delta).clamp(
          0.0, _scrollCtrl.position.maxScrollExtent),
      duration: const Duration(milliseconds: 300),
      curve   : Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 800;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit : (_) => setState(() => _hovering = false),
      child  : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Section header ────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 20, 12),
            child  : Row(
              children: [
                // Blue left accent bar
                Container(
                  width : 3,
                  height: 18,
                  color : Primitives.shahidBlue,
                  margin: const EdgeInsets.only(right: 10),
                ),
                Text(
                  widget.title,
                  style: const TextStyle(
                    color        : Primitives.shahidText,
                    fontSize     : 17,
                    fontWeight   : FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                const Spacer(),
                if (widget.onSeeAll != null)
                  _SeeAllBtn(onTap: widget.onSeeAll!),
              ],
            ),
          ),

          // ── Card row with optional arrow buttons ──────────────────────────
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: _rowH,
                child : ListView.separated(
                  controller      : _scrollCtrl,
                  padding         : const EdgeInsets.symmetric(horizontal: _padH),
                  scrollDirection : Axis.horizontal,
                  itemCount       : widget.movies.length,
                  separatorBuilder: (_, __) => const SizedBox(width: _gap),
                  itemBuilder     : (ctx, i) => MovieCard(
                    movie : widget.movies[i],
                    width : _cardW,
                    height: _cardH,
                  ),
                ),
              ),

              // Left arrow
              if (isWide)
                AnimatedOpacity(
                  opacity : _hovering ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child   : Align(
                    alignment: Alignment.centerLeft,
                    child    : _ArrowBtn(
                      icon : Icons.chevron_left,
                      onTap: () => _scrollBy(-(_cardW + _gap) * 3),
                    ),
                  ),
                ),

              // Right arrow
              if (isWide)
                AnimatedOpacity(
                  opacity : _hovering ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child   : Align(
                    alignment: Alignment.centerRight,
                    child    : _ArrowBtn(
                      icon : Icons.chevron_right,
                      onTap: () => _scrollBy((_cardW + _gap) * 3),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Arrow button ──────────────────────────────────────────────────────────────
class _ArrowBtn extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _ArrowBtn({required this.icon, required this.onTap});
  @override
  State<_ArrowBtn> createState() => _ArrowBtnState();
}

class _ArrowBtnState extends State<_ArrowBtn> {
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
          duration: const Duration(milliseconds: 150),
          width   : 36,
          height  : 72,
          margin  : const EdgeInsets.symmetric(horizontal: 4),
          color   : _h
              ? const Color(0xCC181D25)
              : const Color(0x99181D25),
          child: Icon(
            widget.icon,
            color: _h ? Primitives.shahidText : Primitives.shahidTextSec,
            size : 26,
          ),
        ),
      ),
    );
  }
}

// ── See all button ────────────────────────────────────────────────────────────
class _SeeAllBtn extends StatefulWidget {
  final VoidCallback onTap;
  const _SeeAllBtn({required this.onTap});
  @override
  State<_SeeAllBtn> createState() => _SeeAllBtnState();
}

class _SeeAllBtnState extends State<_SeeAllBtn> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit : (_) => setState(() => _h = false),
      cursor : SystemMouseCursors.click,
      child  : GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 150),
          style   : TextStyle(
            color     : _h ? Primitives.shahidText : Primitives.shahidTextMuted,
            fontSize  : 12,
            fontWeight: FontWeight.w500,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children    : [
              const Text('See all'),
              AnimatedRotation(
                turns   : _h ? 0.0 : 0.0,
                duration: const Duration(milliseconds: 150),
                child   : Icon(
                  Icons.chevron_right,
                  size : 16,
                  color: _h ? Primitives.shahidText : Primitives.shahidTextMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
