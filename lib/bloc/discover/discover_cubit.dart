import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/movie_details.dart';
import '../../repository/movie_repository.dart';
import 'discover_state.dart';

class DiscoverCubit extends Cubit<DiscoverState> {
  final MovieRepository _repo;
  List<Genre> _genres = const [];

  DiscoverCubit(this._repo) : super(DiscoverInitial());

  Future<void> _ensureGenresLoaded() async {
    if (_genres.isNotEmpty) return;
    final (genres, failure) = await _repo.getGenreList();
    if (failure == null && genres != null) {
      _genres = genres;
    }
  }

  Future<void> loadPopular() async {
    emit(DiscoverLoading());
    await _ensureGenresLoaded();
    final (movies, failure) = await _repo.getPopular(page: 1);
    if (failure != null) {
      emit(DiscoverError(failure.message));
      return;
    }
    emit(DiscoverLoaded(
      movies: movies ?? [],
      genres: _genres,
      currentPage: 1,
      hasMore: (movies?.length ?? 0) >= 20,
    ));
  }

  Future<void> searchMovies(String query) async {
    if (query.trim().isEmpty) {
      await loadPopular();
      return;
    }
    emit(DiscoverLoading());
    await _ensureGenresLoaded();
    final (movies, failure) = await _repo.searchMovies(query, page: 1);
    if (failure != null) {
      emit(DiscoverError(failure.message));
      return;
    }
    emit(DiscoverLoaded(
      movies: movies ?? [],
      genres: _genres,
      currentPage: 1,
      hasMore: (movies?.length ?? 0) >= 20,
      activeQuery: query,
    ));
  }

  Future<void> loadByGenre(int genreId) async {
    emit(DiscoverLoading());
    await _ensureGenresLoaded();
    final (movies, failure) = await _repo.discoverByGenre(genreId, page: 1);
    if (failure != null) {
      emit(DiscoverError(failure.message));
      return;
    }
    emit(DiscoverLoaded(
      movies: movies ?? [],
      genres: _genres,
      currentPage: 1,
      hasMore: (movies?.length ?? 0) >= 20,
      activeGenreId: genreId,
    ));
  }

  Future<void> loadMore() async {
    final current = state;
    if (current is! DiscoverLoaded || !current.hasMore) return;
    final nextPage = current.currentPage + 1;

    final result = current.activeQuery != null
        ? await _repo.searchMovies(current.activeQuery!, page: nextPage)
        : current.activeGenreId != null
            ? await _repo.discoverByGenre(current.activeGenreId!,
                page: nextPage)
            : await _repo.getPopular(page: nextPage);

    if (result.$2 != null) return;
    final newMovies = result.$1 ?? [];
    emit(current.copyWith(
      movies: [...current.movies, ...newMovies],
      currentPage: nextPage,
      hasMore: newMovies.length >= 20,
    ));
  }
}
