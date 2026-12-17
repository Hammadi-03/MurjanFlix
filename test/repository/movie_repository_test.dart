import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:murjan_film/core/error/failures.dart';
import 'package:murjan_film/core/network/api_endpoints.dart';
import 'package:murjan_film/repository/movie_repository.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late MovieRepository repository;

  setUp(() {
    mockDio = MockDio();
    repository = MovieRepository(mockDio);
  });

  final sampleMovieJson = {
    'id': 550,
    'title': 'Fight Club',
    'original_title': 'Fight Club',
    'original_language': 'en',
    'overview': 'Overview',
    'vote_average': 8.4,
    'vote_count': 1000,
    'popularity': 50.0,
    'adult': false,
    'video': false,
    'genre_ids': [18],
  };

  Response<dynamic> okResponse(String path, dynamic data) => Response(
        requestOptions: RequestOptions(path: path),
        statusCode: 200,
        data: data,
      );

  test('getNowPlaying returns list of movies on 200', () async {
    when(() => mockDio.get(
          ApiEndpoints.nowPlaying,
          queryParameters: {'page': 1},
        )).thenAnswer((_) async => okResponse(ApiEndpoints.nowPlaying, {
          'page': 1,
          'results': [sampleMovieJson],
          'total_pages': 1,
          'total_results': 1,
        }));

    final (movies, failure) = await repository.getNowPlaying();
    expect(failure, isNull);
    expect(movies, hasLength(1));
    expect(movies!.first.title, 'Fight Club');
  });

  test('getPopular, getTopRated, getUpcoming, getTrending return movies',
      () async {
    for (final endpoint in [
      ApiEndpoints.popular,
      ApiEndpoints.topRated,
      ApiEndpoints.upcoming,
      ApiEndpoints.trendingMovies,
    ]) {
      when(() => mockDio.get(endpoint, queryParameters: {'page': 1}))
          .thenAnswer((_) async => okResponse(endpoint, {
                'page': 1,
                'results': [sampleMovieJson],
                'total_pages': 1,
                'total_results': 1,
              }));
    }

    expect((await repository.getPopular()).$1, hasLength(1));
    expect((await repository.getTopRated()).$1, hasLength(1));
    expect((await repository.getUpcoming()).$1, hasLength(1));
    expect((await repository.getTrending()).$1, hasLength(1));
  });

  test('searchMovies passes query and page', () async {
    when(() => mockDio.get(
          ApiEndpoints.searchMovies,
          queryParameters: {'query': 'Inception', 'page': 1},
        )).thenAnswer((_) async => okResponse(ApiEndpoints.searchMovies, {
          'page': 1,
          'results': [sampleMovieJson],
          'total_pages': 1,
          'total_results': 1,
        }));

    final (movies, failure) = await repository.searchMovies('Inception');
    expect(failure, isNull);
    expect(movies, hasLength(1));
  });

  test('getMovieDetails, videos, credits, similar, recommendations, genres',
      () async {
    when(() => mockDio.get(ApiEndpoints.movieDetail(550))).thenAnswer(
      (_) async => okResponse(ApiEndpoints.movieDetail(550), {
        'id': 550,
        'title': 'Fight Club',
        'runtime': 139,
        'genres': [],
      }),
    );
    when(() => mockDio.get(ApiEndpoints.movieVideos(550))).thenAnswer(
      (_) async => okResponse(ApiEndpoints.movieVideos(550), {
        'id': 550,
        'results': [],
      }),
    );
    when(() => mockDio.get(ApiEndpoints.movieCredits(550))).thenAnswer(
      (_) async => okResponse(ApiEndpoints.movieCredits(550), {
        'id': 550,
        'cast': [],
        'crew': [],
      }),
    );
    when(() => mockDio.get(ApiEndpoints.movieSimilar(550),
            queryParameters: {'page': 1}))
        .thenAnswer((_) async => okResponse(ApiEndpoints.movieSimilar(550), {
              'page': 1,
              'results': [sampleMovieJson],
            }));
    when(() => mockDio.get(ApiEndpoints.movieRecommendations(550),
            queryParameters: {'page': 1}))
        .thenAnswer((_) async =>
            okResponse(ApiEndpoints.movieRecommendations(550), {
              'page': 1,
              'results': [sampleMovieJson],
            }));
    when(() => mockDio.get(ApiEndpoints.genreList)).thenAnswer(
      (_) async => okResponse(ApiEndpoints.genreList, {
        'genres': [
          {'id': 28, 'name': 'Action'},
        ],
      }),
    );
    when(() => mockDio.get(ApiEndpoints.discover,
            queryParameters: {'with_genres': 28, 'page': 1}))
        .thenAnswer((_) async => okResponse(ApiEndpoints.discover, {
              'page': 1,
              'results': [sampleMovieJson],
            }));

    expect((await repository.getMovieDetails(550)).$1?.title, 'Fight Club');
    expect((await repository.getMovieVideos(550)).$1?.id, 550);
    expect((await repository.getMovieCredits(550)).$1?.id, 550);
    expect((await repository.getSimilarMovies(550)).$1, hasLength(1));
    expect((await repository.getRecommendations(550)).$1, hasLength(1));
    expect((await repository.getGenreList()).$1?.first.name, 'Action');
    expect((await repository.discoverByGenre(28)).$1, hasLength(1));
  });

  test('returns ServerFailure on badResponse DioException', () async {
    final req = RequestOptions(path: ApiEndpoints.popular);
    when(() => mockDio.get(ApiEndpoints.popular, queryParameters: {'page': 1}))
        .thenThrow(DioException(
      requestOptions: req,
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: req,
        statusCode: 401,
        data: {'status_message': 'Invalid API key'},
      ),
    ));

    final (movies, failure) = await repository.getPopular();
    expect(movies, isNull);
    expect(failure, isA<ServerFailure>());
    expect(failure!.message, 'Invalid API key');
  });

  test('returns NetworkFailure on connectionTimeout', () async {
    final req = RequestOptions(path: ApiEndpoints.popular);
    when(() => mockDio.get(ApiEndpoints.popular, queryParameters: {'page': 1}))
        .thenThrow(DioException(
      requestOptions: req,
      type: DioExceptionType.connectionTimeout,
    ));

    final (movies, failure) = await repository.getPopular();
    expect(movies, isNull);
    expect(failure, isA<NetworkFailure>());
  });
}
