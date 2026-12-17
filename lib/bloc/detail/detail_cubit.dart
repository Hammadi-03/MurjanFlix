import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/movie.dart';
import '../../repository/movie_repository.dart';
import '../../repository/watchlist_repository.dart';
import 'detail_state.dart';

class DetailCubit extends Cubit<DetailState> {
  final MovieRepository _movieRepo;
  final WatchlistRepository _watchlistRepo;

  DetailCubit(this._movieRepo, this._watchlistRepo) : super(DetailInitial());

  Future<void> loadDetail(int movieId) async {
    emit(DetailLoading());

    final results = await Future.wait([
      _movieRepo.getMovieDetails(movieId),
      _movieRepo.getMovieVideos(movieId),
      _movieRepo.getMovieCredits(movieId),
      _movieRepo.getSimilarMovies(movieId),
    ]);

    final detailResult = results[0] as (dynamic, dynamic);
    if (detailResult.$2 != null) {
      emit(DetailError(detailResult.$2.message));
      return;
    }

    final videosResult = results[1] as (dynamic, dynamic);
    final creditsResult = results[2] as (dynamic, dynamic);
    final similarResult = results[3] as (dynamic, dynamic);

    emit(DetailLoaded(
      details: detailResult.$1,
      videos: videosResult.$1,
      credits: creditsResult.$1,
      similar: similarResult.$1 ?? [],
      isInWatchlist: _watchlistRepo.isInWatchlist(movieId),
    ));
  }

  Future<void> toggleWatchlist(Movie movie) async {
    final current = state;
    if (current is! DetailLoaded) return;
    if (current.isInWatchlist) {
      await _watchlistRepo.removeFromWatchlist(movie.id);
    } else {
      await _watchlistRepo.addToWatchlist(movie);
    }
    emit(current.copyWith(isInWatchlist: !current.isInWatchlist));
  }
}
