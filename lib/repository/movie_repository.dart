import 'package:dio/dio.dart';
import '../core/error/exception_handler.dart';
import '../core/error/failures.dart';
import '../core/network/api_endpoints.dart';
import '../model/movie.dart';
import '../model/movie_details.dart';
import '../model/movie_videos.dart';
import '../model/movie_credits.dart';
import '../model/movie_response.dart';

class MovieRepository {
  final Dio _dio;

  MovieRepository(this._dio);

  Future<(List<Movie>?, Failure?)> getNowPlaying({int page = 1}) =>
      _fetchMovieList(ApiEndpoints.nowPlaying, page);

  Future<(List<Movie>?, Failure?)> getPopular({int page = 1}) =>
      _fetchMovieList(ApiEndpoints.popular, page);

  Future<(List<Movie>?, Failure?)> getTopRated({int page = 1}) =>
      _fetchMovieList(ApiEndpoints.topRated, page);

  Future<(List<Movie>?, Failure?)> getUpcoming({int page = 1}) =>
      _fetchMovieList(ApiEndpoints.upcoming, page);

  Future<(List<Movie>?, Failure?)> getTrending({int page = 1}) =>
      _fetchMovieList(ApiEndpoints.trendingMovies, page);

  Future<(List<Movie>?, Failure?)> searchMovies(
      String query, {int page = 1}) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.searchMovies,
        queryParameters: {'query': query, 'page': page},
      );
      final movies = MovieResponse.fromJson(response.data)
          .results
          .map(Movie.fromJson)
          .toList();
      return (movies, null);
    } on DioException catch (e) {
      return (null, handleDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }

  Future<(MovieDetails?, Failure?)> getMovieDetails(int id) async {
    try {
      final response = await _dio.get(ApiEndpoints.movieDetail(id));
      return (MovieDetails.fromJson(response.data), null);
    } on DioException catch (e) {
      return (null, handleDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }

  Future<(MovieVideosResponse?, Failure?)> getMovieVideos(int id) async {
    try {
      final response = await _dio.get(ApiEndpoints.movieVideos(id));
      return (MovieVideosResponse.fromJson(response.data), null);
    } on DioException catch (e) {
      return (null, handleDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }

  Future<(MovieCredits?, Failure?)> getMovieCredits(int id) async {
    try {
      final response = await _dio.get(ApiEndpoints.movieCredits(id));
      return (MovieCredits.fromJson(response.data), null);
    } on DioException catch (e) {
      return (null, handleDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }

  Future<(List<Movie>?, Failure?)> getSimilarMovies(int id,
      {int page = 1}) =>
      _fetchMovieListFromPath(ApiEndpoints.movieSimilar(id), page);

  Future<(List<Movie>?, Failure?)> getRecommendations(int id,
      {int page = 1}) =>
      _fetchMovieListFromPath(ApiEndpoints.movieRecommendations(id), page);

  Future<(List<Movie>?, Failure?)> discoverByGenre(int genreId,
      {int page = 1}) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.discover,
        queryParameters: {'with_genres': genreId, 'page': page},
      );
      final movies = MovieResponse.fromJson(response.data)
          .results
          .map(Movie.fromJson)
          .toList();
      return (movies, null);
    } on DioException catch (e) {
      return (null, handleDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }

  Future<(List<Genre>?, Failure?)> getGenreList() async {
    try {
      final response = await _dio.get(ApiEndpoints.genreList);
      final genres = (response.data['genres'] as List<dynamic>)
          .map((e) => Genre.fromJson(e as Map<String, dynamic>))
          .toList();
      return (genres, null);
    } on DioException catch (e) {
      return (null, handleDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }

  // Private helpers
  Future<(List<Movie>?, Failure?)> _fetchMovieList(
      String path, int page) async {
    try {
      final response =
          await _dio.get(path, queryParameters: {'page': page});
      final movies = MovieResponse.fromJson(response.data)
          .results
          .map(Movie.fromJson)
          .toList();
      return (movies, null);
    } on DioException catch (e) {
      return (null, handleDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }

  Future<(List<Movie>?, Failure?)> _fetchMovieListFromPath(
      String path, int page) async {
    try {
      final response =
          await _dio.get(path, queryParameters: {'page': page});
      final movies = MovieResponse.fromJson(response.data)
          .results
          .map(Movie.fromJson)
          .toList();
      return (movies, null);
    } on DioException catch (e) {
      return (null, handleDioException(e));
    } catch (e) {
      return (null, UnknownFailure(e.toString()));
    }
  }
}
