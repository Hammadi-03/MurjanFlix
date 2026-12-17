import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens/primitives.dart';
import '../widgets/language_picker.dart';

// ─── MainShell ────────────────────────────────────────────────────────────────
// Desktop  → full-width top navbar (logo | nav links | utilities)
// Mobile   → top navbar (logo | hamburger) + bottom tab bar
class MainShell extends StatelessWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  static int _indexFromLocation(String location) {
    if (location.startsWith('/discover'))  return 1;
    if (location.startsWith('/search'))    return 2;
    if (location.startsWith('/watchlist')) return 3;
    return 0;
  }

  static void _navigate(BuildContext ctx, int i) {
    switch (i) {
      case 0: ctx.go('/home');
      case 1: ctx.go('/discover');
      case 2: ctx.go('/search');
      case 3: ctx.go('/watchlist');
    }
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final idx      = _indexFromLocation(location);
    final isWide   = MediaQuery.sizeOf(context).width >= 800;
    final l10n     = AppLocalizations.of(context);

    final navLabels = [
      l10n.navHome, l10n.navDiscover, l10n.navSearch, l10n.navWatchlist,
    ];

    if (isWide) {
      return Scaffold(
        backgroundColor: Primitives.shahidBg,
        body: Column(
          children: [
            _TopNav(
              selectedIndex: idx,
              labels       : navLabels,
              onNavigate   : (i) => _navigate(context, i),
            ),
            Expanded(child: child),
          ],
        ),
      );
    }

    // ── Mobile layout ──────────────────────────────────────────────────────
    return Scaffold(
      backgroundColor: Primitives.shahidBg,
      body: Column(
        children: [
          _MobileTopBar(
            selectedIndex: idx,
            labels       : navLabels,
            onNavigate   : (i) => _navigate(context, i),
          ),
          Expanded(child: child),
        ],
      ),
      bottomNavigationBar: _BottomTabBar(
        selectedIndex: idx,
        labels       : navLabels,
        onNavigate   : (i) => _navigate(context, i),
      ),
    );
  }
}

// ─── Desktop Top Navbar ───────────────────────────────────────────────────────
class _TopNav extends StatefulWidget {
  final int selectedIndex;
  final List<String> labels;
  final ValueChanged<int> onNavigate;
  const _TopNav({
    required this.selectedIndex,
    required this.labels,
    required this.onNavigate,
  });
  @override
  State<_TopNav> createState() => _TopNavState();
}

class _TopNavState extends State<_TopNav> {
  double _scrollOffset = 0;

  // expose the scroll offset so the home screen can feed it
  // (we listen via a notification instead — no coupling needed)

  @override
  Widget build(BuildContext context) {
    // Listen for scroll notifications bubbling up from the child
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        if (n is ScrollUpdateNotification) {
          setState(() => _scrollOffset = n.metrics.pixels);
        }
        return false; // let the notification keep bubbling
      },
      child: _NavBar(
        scrollOffset : _scrollOffset,
        selectedIndex: widget.selectedIndex,
        labels       : widget.labels,
        onNavigate   : widget.onNavigate,
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  final double scrollOffset;
  final int selectedIndex;
  final List<String> labels;
  final ValueChanged<int> onNavigate;

  const _NavBar({
    required this.scrollOffset,
    required this.selectedIndex,
    required this.labels,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final opacity = (scrollOffset / 60).clamp(0.0, 1.0);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height  : 64,
      color   : Color.fromRGBO(24, 29, 37, 0.1 + opacity * 0.88),
      child   : Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child  : Row(
          children: [
            // ── Logo ──────────────────────────────────────────────────────
            _Logo(),

            const SizedBox(width: 40),

            // ── Nav links ─────────────────────────────────────────────────
            Expanded(
              child: Row(
                children: List.generate(labels.length, (i) => _NavLink(
                  label   : labels[i],
                  selected: selectedIndex == i,
                  onTap   : () => onNavigate(i),
                )),
              ),
            ),

            // ── Utilities (search + language) ─────────────────────────────
            const LanguagePickerButton(),
            const SizedBox(width: 6),
            _SearchIcon(),
          ],
        ),
      ),
    );
  }
}

// ─── Mobile top bar (logo + search only, no nav links) ───────────────────────
class _MobileTopBar extends StatelessWidget {
  final int selectedIndex;
  final List<String> labels;
  final ValueChanged<int> onNavigate;
  const _MobileTopBar({
    required this.selectedIndex,
    required this.labels,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height    : 56,
      color     : Primitives.shahidBg,
      padding   : const EdgeInsets.symmetric(horizontal: 16),
      child     : Row(
        children: [
          _Logo(),
          const Spacer(),
          const LanguagePickerButton(),
          const SizedBox(width: 4),
          _SearchIcon(),
        ],
      ),
    );
  }
}

// ─── Shared sub-widgets ───────────────────────────────────────────────────────
class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        children: [
          TextSpan(
            text : 'Murjan',
            style: TextStyle(
              color        : Primitives.shahidText,
              fontSize     : 20,
              fontWeight   : FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          TextSpan(
            text : 'Flix',
            style: TextStyle(
              color        : Primitives.shahidBlue,
              fontSize     : 20,
              fontWeight   : FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon     : const Icon(Icons.search,
          color: Primitives.shahidTextSec, size: 22),
      onPressed: () => context.go('/search'),
      tooltip  : AppLocalizations.of(context).navSearch,
    );
  }
}

// ─── Desktop nav link with animated underline ────────────────────────────────
class _NavLink extends StatefulWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _NavLink({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink>
    with SingleTickerProviderStateMixin {
  bool _hovered = false;
  late final AnimationController _lineCtrl;
  late final Animation<double>   _lineAnim;

  @override
  void initState() {
    super.initState();
    _lineCtrl = AnimationController(
      vsync   : this,
      duration: const Duration(milliseconds: 180),
    );
    _lineAnim = CurvedAnimation(parent: _lineCtrl, curve: Curves.easeOut);
    if (widget.selected) _lineCtrl.value = 1.0;
  }

  @override
  void didUpdateWidget(_NavLink old) {
    super.didUpdateWidget(old);
    if (widget.selected != old.selected) {
      widget.selected ? _lineCtrl.forward() : _lineCtrl.reverse();
    }
  }

  @override
  void dispose() {
    _lineCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.selected || _hovered;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit : (_) => setState(() => _hovered = false),
      cursor : SystemMouseCursors.click,
      child  : GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child  : Column(
            mainAxisSize     : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 150),
                style   : TextStyle(
                  color     : active
                      ? Primitives.shahidText
                      : Primitives.shahidTextMuted,
                  fontSize  : 14,
                  fontWeight: widget.selected
                      ? FontWeight.w700
                      : FontWeight.w500,
                ),
                child: Text(widget.label),
              ),
              const SizedBox(height: 4),
              // Animated underline bar
              AnimatedBuilder(
                animation: _lineAnim,
                builder  : (_, __) => Container(
                  height: 2,
                  width : _hovered || widget.selected
                      ? 24 * _lineAnim.value + (_hovered && !widget.selected ? 24 : 0)
                      : 0,
                  color : Primitives.shahidBlue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Mobile bottom tab bar ────────────────────────────────────────────────────
class _BottomTabBar extends StatelessWidget {
  final int selectedIndex;
  final List<String> labels;
  final ValueChanged<int> onNavigate;

  static const _icons = [
    Icons.home_outlined,
    Icons.explore_outlined,
    Icons.search_outlined,
    Icons.bookmark_outline,
  ];
  static const _selectedIcons = [
    Icons.home,
    Icons.explore,
    Icons.search,
    Icons.bookmark,
  ];

  const _BottomTabBar({
    required this.selectedIndex,
    required this.labels,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color : Color(0xF2181D25),
        border: Border(
          top: BorderSide(color: Primitives.shahidBorder, width: 0.5),
        ),
      ),
      child: SafeArea(
        top  : false,
        child: SizedBox(
          height: 54,
          child : Row(
            children: List.generate(4, (i) {
              final sel = selectedIndex == i;
              return Expanded(
                child: GestureDetector(
                  onTap    : () => onNavigate(i),
                  behavior : HitTestBehavior.opaque,
                  child    : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 150),
                        child   : Icon(
                          sel ? _selectedIcons[i] : _icons[i],
                          key  : ValueKey(sel),
                          color: sel
                              ? Primitives.shahidBlue
                              : Primitives.shahidTextMuted,
                          size : 22,
                        ),
                      ),
                      if (sel) ...[
                        const SizedBox(height: 2),
                        Text(
                          labels[i],
                          style: const TextStyle(
                            color     : Primitives.shahidBlue,
                            fontSize  : 10,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
