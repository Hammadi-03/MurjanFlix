import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  AppConfig._();

  static String get tmdbApiKey =>
      dotenv.env['TMDB_API_KEY'] ?? (throw Exception('TMDB_API_KEY not set'));

  static String get tmdbReadAccessToken =>
      dotenv.env['TMDB_READ_ACCESS_TOKEN'] ??
      (throw Exception('TMDB_READ_ACCESS_TOKEN not set'));

  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/';
  static const String w500 = '${imageBaseUrl}w500';
  static const String w780 = '${imageBaseUrl}w780';
  static const String original = '${imageBaseUrl}original';
  static const String youtubeBase = 'https://www.youtube.com/watch?v=';
  static const String youtubeThumbnail = 'https://img.youtube.com/vi/';
}
