import 'package:flutter_test/flutter_test.dart';
import 'package:murjan_film/model/movie.dart';
import 'package:murjan_film/repository/watchlist_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late WatchlistRepository repository;

  const sampleMovie = Movie(
    id: 550,
    title: 'Fight Club',
    originalTitle: 'Fight Club',
    originalLanguage: 'en',
    overview: 'Overview',
    voteAverage: 8.4,
    voteCount: 1000,
    popularity: 50.0,
    releaseDate: '1999-10-15',
    adult: false,
    video: false,
    genreIds: [18],
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    repository = WatchlistRepository(prefs);
  });

  test('starts empty', () {
    expect(repository.getWatchlist(), isEmpty);
    expect(repository.isInWatchlist(550), isFalse);
  });

  test('addToWatchlist avoids duplicates and persists', () async {
    await repository.addToWatchlist(sampleMovie);
    await repository.addToWatchlist(sampleMovie);
    expect(repository.getWatchlist(), hasLength(1));
    expect(repository.isInWatchlist(550), isTrue);
  });

  test('removeFromWatchlist removes movie', () async {
    await repository.addToWatchlist(sampleMovie);
    await repository.removeFromWatchlist(550);
    expect(repository.getWatchlist(), isEmpty);
    expect(repository.isInWatchlist(550), isFalse);
  });
}
