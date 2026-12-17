import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:murjan_film/bloc/detail/detail_cubit.dart';
import 'package:murjan_film/bloc/detail/detail_state.dart';
import 'package:murjan_film/core/error/failures.dart';
import 'package:murjan_film/model/movie.dart';
import 'package:murjan_film/model/movie_credits.dart';
import 'package:murjan_film/model/movie_details.dart';
import 'package:murjan_film/model/movie_videos.dart';
import 'package:murjan_film/repository/movie_repository.dart';
import 'package:murjan_film/repository/watchlist_repository.dart';

class MockMovieRepository extends Mock implements MovieRepository {}

class MockWatchlistRepository extends Mock implements WatchlistRepository {}

void main() {
  late MockMovieRepository movieRepo;
  late MockWatchlistRepository watchlistRepo;

  const details = MovieDetails(
    id: 550,
    title: 'Fight Club',
    originalTitle: 'Fight Club',
    originalLanguage: 'en',
    overview: 'Overview',
    voteAverage: 8.4,
    voteCount: 1000,
    popularity: 50.0,
    adult: false,
    video: false,
    runtime: 139,
    status: 'Released',
    budget: 63000000,
    revenue: 100853753,
    genres: [],
    productionCompanies: [],
    productionCountries: [],
    spokenLanguages: [],
  );

  const videos = MovieVideosResponse(id: 550, results: []);
  const credits = MovieCredits(id: 550, cast: [], crew: []);
  const similar = <Movie>[];

  const movie = Movie(
    id: 550,
    title: 'Fight Club',
    originalTitle: 'Fight Club',
    originalLanguage: 'en',
    overview: 'Overview',
    voteAverage: 8.4,
    voteCount: 1000,
    popularity: 50.0,
    adult: false,
    video: false,
    genreIds: [],
  );

  setUp(() {
    movieRepo = MockMovieRepository();
    watchlistRepo = MockWatchlistRepository();
    registerFallbackValue(movie);
  });

  blocTest<DetailCubit, DetailState>(
    'emits [DetailLoading, DetailLoaded] and toggles watchlist',
    build: () {
      when(() => movieRepo.getMovieDetails(550))
          .thenAnswer((_) async => (details, null));
      when(() => movieRepo.getMovieVideos(550))
          .thenAnswer((_) async => (videos, null));
      when(() => movieRepo.getMovieCredits(550))
          .thenAnswer((_) async => (credits, null));
      when(() => movieRepo.getSimilarMovies(550))
          .thenAnswer((_) async => (similar, null));
      when(() => watchlistRepo.isInWatchlist(550)).thenReturn(false);
      when(() => watchlistRepo.addToWatchlist(any())).thenAnswer((_) async {});
      return DetailCubit(movieRepo, watchlistRepo);
    },
    act: (cubit) async {
      await cubit.loadDetail(550);
      await cubit.toggleWatchlist(movie);
    },
    expect: () => [
      DetailLoading(),
      const DetailLoaded(
        details: details,
        videos: videos,
        credits: credits,
        similar: similar,
        isInWatchlist: false,
      ),
      const DetailLoaded(
        details: details,
        videos: videos,
        credits: credits,
        similar: similar,
        isInWatchlist: true,
      ),
    ],
  );

  blocTest<DetailCubit, DetailState>(
    'emits [DetailLoading, DetailError] when getMovieDetails fails',
    build: () {
      when(() => movieRepo.getMovieDetails(550))
          .thenAnswer((_) async => (null, const ServerFailure('Not found')));
      when(() => movieRepo.getMovieVideos(550))
          .thenAnswer((_) async => (videos, null));
      when(() => movieRepo.getMovieCredits(550))
          .thenAnswer((_) async => (credits, null));
      when(() => movieRepo.getSimilarMovies(550))
          .thenAnswer((_) async => (similar, null));
      return DetailCubit(movieRepo, watchlistRepo);
    },
    act: (cubit) => cubit.loadDetail(550),
    expect: () => [
      DetailLoading(),
      const DetailError('Not found'),
    ],
  );
}
