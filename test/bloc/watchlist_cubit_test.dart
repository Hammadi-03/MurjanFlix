import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:murjan_film/bloc/watchlist/watchlist_cubit.dart';
import 'package:murjan_film/bloc/watchlist/watchlist_state.dart';
import 'package:murjan_film/model/movie.dart';
import 'package:murjan_film/repository/watchlist_repository.dart';

class MockWatchlistRepository extends Mock implements WatchlistRepository {}

void main() {
  late MockWatchlistRepository repo;

  const movie = Movie(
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
  );

  setUp(() {
    repo = MockWatchlistRepository();
    registerFallbackValue(movie);
  });

  blocTest<WatchlistCubit, WatchlistState>(
    'loadWatchlist, addMovie, removeMovie emit updated WatchlistLoaded states',
    build: () {
      var list = <Movie>[];
      when(() => repo.getWatchlist()).thenAnswer((_) => List.of(list));
      when(() => repo.addToWatchlist(any())).thenAnswer((inv) async {
        list = [...list, inv.positionalArguments.first as Movie];
      });
      when(() => repo.removeFromWatchlist(1)).thenAnswer((_) async {
        list = [];
      });
      return WatchlistCubit(repo);
    },
    act: (cubit) async {
      cubit.loadWatchlist();
      await cubit.addMovie(movie);
      await cubit.removeMovie(1);
    },
    expect: () => [
      const WatchlistLoaded([]),
      const WatchlistLoaded([movie]),
      const WatchlistLoaded([]),
    ],
  );
}
