import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:murjan_film/bloc/discover/discover_cubit.dart';
import 'package:murjan_film/bloc/discover/discover_state.dart';
import 'package:murjan_film/model/movie.dart';
import 'package:murjan_film/model/movie_details.dart';
import 'package:murjan_film/repository/movie_repository.dart';

class MockMovieRepository extends Mock implements MovieRepository {}

void main() {
  late MockMovieRepository repo;

  const genres = [Genre(id: 28, name: 'Action')];
  final movies = List.generate(
    20,
    (i) => Movie(
      id: i,
      title: 'Movie $i',
      originalTitle: 'Movie $i',
      originalLanguage: 'en',
      overview: '',
      voteAverage: 7.0,
      voteCount: 10,
      popularity: 1.0,
      adult: false,
      video: false,
      genreIds: const [28],
    ),
  );

  setUp(() {
    repo = MockMovieRepository();
    when(() => repo.getGenreList()).thenAnswer((_) async => (genres, null));
  });

  blocTest<DiscoverCubit, DiscoverState>(
    'loadPopular loads genres and page 1, then loadMore appends page 2',
    build: () {
      when(() => repo.getPopular(page: 1)).thenAnswer((_) async => (movies, null));
      when(() => repo.getPopular(page: 2))
          .thenAnswer((_) async => (movies.take(5).toList(), null));
      return DiscoverCubit(repo);
    },
    act: (cubit) async {
      await cubit.loadPopular();
      await cubit.loadMore();
    },
    expect: () => [
      DiscoverLoading(),
      DiscoverLoaded(
        movies: movies,
        genres: genres,
        currentPage: 1,
        hasMore: true,
      ),
      DiscoverLoaded(
        movies: [...movies, ...movies.take(5)],
        genres: genres,
        currentPage: 2,
        hasMore: false,
      ),
    ],
  );

  blocTest<DiscoverCubit, DiscoverState>(
    'loadByGenre filters by genreId',
    build: () {
      when(() => repo.discoverByGenre(28, page: 1))
          .thenAnswer((_) async => (movies, null));
      return DiscoverCubit(repo);
    },
    act: (cubit) => cubit.loadByGenre(28),
    expect: () => [
      DiscoverLoading(),
      DiscoverLoaded(
        movies: movies,
        genres: genres,
        currentPage: 1,
        hasMore: true,
        activeGenreId: 28,
      ),
    ],
  );
}
