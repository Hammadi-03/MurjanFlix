import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:murjan_film/core/config/app_config.dart';
import 'package:murjan_film/model/movie.dart';
import 'package:murjan_film/model/movie_credits.dart';
import 'package:murjan_film/model/movie_details.dart';
import 'package:murjan_film/model/movie_videos.dart';

void main() {
  group('AppConfig', () {
    test('reads TMDB keys from dotenv without hardcoding', () {
      dotenv.loadFromString(
        envString:
            'TMDB_API_KEY=test_key_123\nTMDB_READ_ACCESS_TOKEN=test_token_abc',
      );
      expect(AppConfig.tmdbApiKey, 'test_key_123');
      expect(AppConfig.tmdbReadAccessToken, 'test_token_abc');
      expect(AppConfig.baseUrl, 'https://api.themoviedb.org/3');
    });

    test('throws when TMDB keys are missing from dotenv', () {
      dotenv.loadFromString(envString: 'OTHER_KEY=1');
      expect(() => AppConfig.tmdbApiKey, throwsException);
      expect(() => AppConfig.tmdbReadAccessToken, throwsException);
    });
  });

  group('Movie model', () {
    test('fromJson and toJson round-trip preserves fields', () {
      final json = {
        'id': 550,
        'title': 'Fight Club',
        'original_title': 'Fight Club',
        'original_language': 'en',
        'overview': 'An insomniac office worker...',
        'poster_path': '/pB8BM7pdSp6B6Ih7QZ4DrQ3PmJK.jpg',
        'backdrop_path': '/hZkgoQYus5vegHoetLkCJzb17zJ.jpg',
        'vote_average': 8.4,
        'vote_count': 28000,
        'popularity': 65.5,
        'release_date': '1999-10-15',
        'adult': false,
        'video': false,
        'genre_ids': [18, 53],
      };

      final movie = Movie.fromJson(json);
      expect(movie.id, 550);
      expect(movie.title, 'Fight Club');
      expect(movie.releaseYear, '1999');
      expect(movie.genreIds, [18, 53]);
      expect(movie.toJson()['id'], 550);
    });

    test('releaseYear returns empty string when releaseDate is null', () {
      const movie = Movie(
        id: 1,
        title: 'Test',
        originalTitle: 'Test',
        originalLanguage: 'en',
        overview: '',
        voteAverage: 0,
        voteCount: 0,
        popularity: 0,
        adult: false,
        video: false,
        genreIds: [],
      );
      expect(movie.releaseYear, '');
    });
  });

  group('MovieDetails & Credits & Videos', () {
    test('MovieDetails formats runtime and releaseYear', () {
      final details = MovieDetails.fromJson({
        'id': 1,
        'title': 'Inception',
        'runtime': 148,
        'release_date': '2010-07-16',
        'genres': [
          {'id': 28, 'name': 'Action'},
        ],
      });
      expect(details.runtimeFormatted, '2h 28m');
      expect(details.releaseYear, '2010');
      expect(details.genres.first.name, 'Action');
    });

    test('MovieVideosResponse selects official YouTube trailer first', () {
      final videos = MovieVideosResponse.fromJson({
        'id': 1,
        'results': [
          {
            'id': '1',
            'key': 'teaserKey',
            'name': 'Teaser',
            'site': 'YouTube',
            'type': 'Teaser',
            'official': true,
          },
          {
            'id': '2',
            'key': 'officialTrailerKey',
            'name': 'Official Trailer',
            'site': 'YouTube',
            'type': 'Trailer',
            'official': true,
          },
        ],
      });
      expect(videos.trailer?.key, 'officialTrailerKey');
    });

    test('MovieCredits finds director', () {
      final credits = MovieCredits.fromJson({
        'id': 1,
        'cast': [
          {'id': 10, 'name': 'Actor', 'character': 'Hero', 'order': 0},
        ],
        'crew': [
          {
            'id': 20,
            'name': 'Christopher Nolan',
            'job': 'Director',
            'department': 'Directing',
          },
        ],
      });
      expect(credits.director?.name, 'Christopher Nolan');
      expect(credits.cast.first.character, 'Hero');
    });
  });
}
