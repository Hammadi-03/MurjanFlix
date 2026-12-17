import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/movie.dart';
import '../../repository/watchlist_repository.dart';
import 'watchlist_state.dart';

class WatchlistCubit extends Cubit<WatchlistState> {
  final WatchlistRepository _repo;

  WatchlistCubit(this._repo) : super(WatchlistInitial());

  void loadWatchlist() {
    final movies = _repo.getWatchlist();
    emit(WatchlistLoaded(movies));
  }

  Future<void> addMovie(Movie movie) async {
    await _repo.addToWatchlist(movie);
    loadWatchlist();
  }

  Future<void> removeMovie(int movieId) async {
    await _repo.removeFromWatchlist(movieId);
    loadWatchlist();
  }

  bool isInWatchlist(int movieId) => _repo.isInWatchlist(movieId);
}
