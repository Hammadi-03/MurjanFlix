import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:murjan_film/bloc/search/search_cubit.dart';
import 'package:murjan_film/bloc/search/search_state.dart';
import 'package:murjan_film/core/error/failures.dart';
import 'package:murjan_film/model/movie.dart';
import 'package:murjan_film/repository/movie_repository.dart';

class MockMovieRepository extends Mock implements MovieRepository {}

void main() {
  late MockMovieRepository repo;

  const movies = [
    Movie(
      id: 1,
      title: 'Inception',
      originalTitle: 'Inception',
      originalLanguage: 'en',
      overview: '',
      voteAverage: 8.8,
      voteCount: 1000,
      popularity: 80.0,
      adult: false,
      video: false,
      genreIds: [28],
    ),
  ];

  setUp(() {
    repo = MockMovieRepository();
  });

  blocTest<SearchCubit, SearchState>(
    'emits [SearchLoading, SearchLoaded] on valid query',
    build: () {
      when(() => repo.searchMovies('Inception', page: 1))
          .thenAnswer((_) async => (movies, null));
      return SearchCubit(repo);
    },
    act: (cubit) => cubit.search('Inception'),
    expect: () => [
      SearchLoading(),
      const SearchLoaded(movies: movies, query: 'Inception'),
    ],
  );

  blocTest<SearchCubit, SearchState>(
    'emits [SearchLoading, SearchError] on failure',
    build: () {
      when(() => repo.searchMovies('Inception', page: 1))
          .thenAnswer((_) async => (null, const NetworkFailure('Offline')));
      return SearchCubit(repo);
    },
    act: (cubit) => cubit.search('Inception'),
    expect: () => [
      SearchLoading(),
      const SearchError('Offline'),
    ],
  );
}
