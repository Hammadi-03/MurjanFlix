import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/movie_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final MovieRepository _repo;

  HomeCubit(this._repo) : super(HomeInitial());

  Future<void> loadHome() async {
    emit(HomeLoading());

    // Fetch all movie lists in parallel
    final results = await Future.wait([
      _repo.getNowPlaying(),
      _repo.getPopular(),
      _repo.getTopRated(),
      _repo.getUpcoming(),
      _repo.getTrending(),
    ]);

    final nowPlayingResult = results[0];
    final popularResult    = results[1];
    final topRatedResult   = results[2];
    final upcomingResult   = results[3];
    final trendingResult   = results[4];

    if (nowPlayingResult.$2 != null) {
      emit(HomeError(nowPlayingResult.$2!.message));
      return;
    }

    final trendingMovies = trendingResult.$1 ?? [];

    // Fetch the trailer key for the hero movie (first trending)
    String? heroTrailerKey;
    if (trendingMovies.isNotEmpty) {
      final (videos, _) =
          await _repo.getMovieVideos(trendingMovies.first.id);
      heroTrailerKey = videos?.trailer?.key;
    }

    emit(HomeLoaded(
      nowPlaying    : nowPlayingResult.$1 ?? [],
      popular       : popularResult.$1 ?? [],
      topRated      : topRatedResult.$1 ?? [],
      upcoming      : upcomingResult.$1 ?? [],
      trending      : trendingMovies,
      heroTrailerKey: heroTrailerKey,
    ));
  }
}
