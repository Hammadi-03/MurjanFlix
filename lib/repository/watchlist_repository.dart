import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/movie.dart';

class WatchlistRepository {
  static const String _key = 'watchlist';
  final SharedPreferences _prefs;

  WatchlistRepository(this._prefs);

  List<Movie> getWatchlist() {
    final raw = _prefs.getStringList(_key) ?? [];
    return raw
        .map((e) => Movie.fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  Future<void> addToWatchlist(Movie movie) async {
    final list = getWatchlist();
    if (list.any((m) => m.id == movie.id)) return;
    list.add(movie);
    await _prefs.setStringList(
        _key, list.map((m) => jsonEncode(m.toJson())).toList());
  }

  Future<void> removeFromWatchlist(int movieId) async {
    final list = getWatchlist()..removeWhere((m) => m.id == movieId);
    await _prefs.setStringList(
        _key, list.map((m) => jsonEncode(m.toJson())).toList());
  }

  bool isInWatchlist(int movieId) =>
      getWatchlist().any((m) => m.id == movieId);
}
