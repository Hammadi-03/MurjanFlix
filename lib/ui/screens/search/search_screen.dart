import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../bloc/search/search_cubit.dart';
import '../../../bloc/search/search_state.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/tokens/primitives.dart';
import '../../widgets/movie_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      context.read<SearchCubit>().search(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Primitives.shahidBg,
      appBar: AppBar(
        backgroundColor: Primitives.shahidBg,
        elevation      : 0,
        title          : Text(
          l10n.searchTitle,
          style: const TextStyle(
            color     : Primitives.shahidText,
            fontSize  : 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child  : TextField(
              controller: _controller,
              onChanged : _onChanged,
              autofocus : false,
              style     : const TextStyle(
                  color: Primitives.shahidText, fontSize: 14),
              decoration: InputDecoration(
                hintText   : l10n.searchHint,
                hintStyle  : const TextStyle(
                    color: Primitives.shahidTextMuted, fontSize: 14),
                prefixIcon : const Icon(Icons.search,
                    color: Primitives.shahidTextMuted, size: 20),
                suffixIcon : IconButton(
                  icon     : const Icon(Icons.close,
                      color: Primitives.shahidTextMuted, size: 18),
                  tooltip  : l10n.searchClear,
                  onPressed: () {
                    _controller.clear();
                    context.read<SearchCubit>().clear();
                  },
                ),
                filled      : true,
                fillColor   : Primitives.shahidSurfaceVar,
                border      : OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide  : BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide  : const BorderSide(
                      color: Primitives.shahidBlue, width: 1.5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          if (state is SearchInitial) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.movie_filter_outlined,
                      size: 64, color: Primitives.shahidBorder),
                  const SizedBox(height: 14),
                  Text(
                    l10n.searchPlaceholder,
                    style: const TextStyle(
                        color  : Primitives.shahidTextMuted,
                        fontSize: 14),
                  ),
                ],
              ),
            );
          }
          if (state is SearchLoading) {
            return const Center(
              child: CircularProgressIndicator(
                  color: Primitives.shahidBlue, strokeWidth: 2),
            );
          }
          if (state is SearchError) {
            return Center(
              child: Text(state.message,
                  style: const TextStyle(
                      color: Primitives.shahidTextMuted, fontSize: 14)),
            );
          }
          if (state is SearchLoaded) {
            if (state.movies.isEmpty) {
              return Center(
                child: Text(
                  '${l10n.searchNoResults} "${state.query}"',
                  style: const TextStyle(
                      color: Primitives.shahidTextMuted, fontSize: 14),
                ),
              );
            }
            return LayoutBuilder(
              builder: (context, constraints) {
                final cols = constraints.maxWidth > 900
                    ? 6
                    : constraints.maxWidth > 600
                        ? 4
                        : 3;
                return GridView.builder(
                  padding      : const EdgeInsets.all(16),
                  gridDelegate : SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount  : cols,
                    crossAxisSpacing: 12,
                    mainAxisSpacing : 16,
                    childAspectRatio: 0.56,
                  ),
                  itemCount   : state.movies.length,
                  itemBuilder : (_, i) => MovieCard(
                    movie : state.movies[i],
                    width : double.infinity,
                    height: 190,
                  ),
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
