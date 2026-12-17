import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:murjan_film/bloc/home/home_cubit.dart';
import 'package:murjan_film/bloc/home/home_state.dart';
import 'package:murjan_film/core/error/failures.dart';
import 'package:murjan_film/model/movie.dart';
import 'package:murjan_film/repository/movie_repository.dart';

class MockMovieRepository extends Mock implements MovieRepository {}

void main() {
  late MockMovieRepository repo;

  const sampleMovies = [
    Movie(
      id: 1,
      title: 'Test Movie',
      originalTitle: 'Test Movie',
      originalLanguage: 'en',
      overview: 'Overview',
      voteAverage: 8.0,
      voteCount: 100,
      popularity: 10.0,
      adult: false,
      video: false,
      genreIds: [28],
    ),
  ];

  setUp(() {
    repo = MockMovieRepository();
  });

  blocTest<HomeCubit, HomeState>(
    'emits [HomeLoading, HomeLoaded] when all endpoints succeed',
    build: () {
      when(() => repo.getNowPlaying()).thenAnswer((_) async => (sampleMovies, null));
      when(() => repo.getPopular()).thenAnswer((_) async => (sampleMovies, null));
      when(() => repo.getTopRated()).thenAnswer((_) async => (sampleMovies, null));
      when(() => repo.getUpcoming()).thenAnswer((_) async => (sampleMovies, null));
      when(() => repo.getTrending()).thenAnswer((_) async => (sampleMovies, null));
      return HomeCubit(repo);
    },
    act: (cubit) => cubit.loadHome(),
    expect: () => [
      HomeLoading(),
      const HomeLoaded(
        nowPlaying: sampleMovies,
        popular: sampleMovies,
        topRated: sampleMovies,
        upcoming: sampleMovies,
        trending: sampleMovies,
      ),
    ],
  );

  blocTest<HomeCubit, HomeState>(
    'emits [HomeLoading, HomeError] when getNowPlaying fails',
    build: () {
      when(() => repo.getNowPlaying())
          .thenAnswer((_) async => (null, const NetworkFailure('No internet')));
      when(() => repo.getPopular()).thenAnswer((_) async => (sampleMovies, null));
      when(() => repo.getTopRated()).thenAnswer((_) async => (sampleMovies, null));
      when(() => repo.getUpcoming()).thenAnswer((_) async => (sampleMovies, null));
      when(() => repo.getTrending()).thenAnswer((_) async => (sampleMovies, null));
      return HomeCubit(repo);
    },
    act: (cubit) => cubit.loadHome(),
    expect: () => [
      HomeLoading(),
      const HomeError('No internet'),
    ],
  );
}
