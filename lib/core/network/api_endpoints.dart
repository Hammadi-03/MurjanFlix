class ApiEndpoints {
  ApiEndpoints._();

  // Movies
  static const String nowPlaying = '/movie/now_playing';
  static const String popular = '/movie/popular';
  static const String topRated = '/movie/top_rated';
  static const String upcoming = '/movie/upcoming';

  static String movieDetail(int id) => '/movie/$id';
  static String movieVideos(int id) => '/movie/$id/videos';
  static String movieCredits(int id) => '/movie/$id/credits';
  static String movieSimilar(int id) => '/movie/$id/similar';
  static String movieRecommendations(int id) => '/movie/$id/recommendations';
  static String movieReviews(int id) => '/movie/$id/reviews';

  // Search
  static const String searchMovies = '/search/movie';

  // Genres
  static const String genreList = '/genre/movie/list';

  // Discover
  static const String discover = '/discover/movie';

  // Trending
  static const String trendingMovies = '/trending/movie/week';
}
