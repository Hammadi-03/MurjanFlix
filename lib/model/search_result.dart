import 'dart:convert';

// SearchResult model — mirrors the TMDB /search/movie response
SearchResult searchResultFromJson(String str) =>
    SearchResult.fromJson(json.decode(str));
String searchResultToJson(SearchResult data) => json.encode(data.toJson());

class SearchResult {
  final int page;
  final List<MovieResult> results;
  final int totalPages;
  final int totalResults;

  SearchResult({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) => SearchResult(
        page: json['page'] ?? 1,
        results: List<MovieResult>.from(
            (json['results'] as List).map((x) => MovieResult.fromJson(x))),
        totalPages: json['total_pages'] ?? 1,
        totalResults: json['total_results'] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'page': page,
        'results': results.map((x) => x.toJson()).toList(),
        'total_pages': totalPages,
        'total_results': totalResults,
      };
}

class MovieResult {
  final int id;
  final String title;
  final String? posterPath;
  final String? backdropPath;
  final String overview;
  final double voteAverage;
  final int voteCount;
  final String? releaseDate;
  final List<int> genreIds;
  final double popularity;
  final bool adult;
  final String originalLanguage;
  final String originalTitle;

  MovieResult({
    required this.id,
    required this.title,
    this.posterPath,
    this.backdropPath,
    required this.overview,
    required this.voteAverage,
    required this.voteCount,
    this.releaseDate,
    required this.genreIds,
    required this.popularity,
    required this.adult,
    required this.originalLanguage,
    required this.originalTitle,
  });

  factory MovieResult.fromJson(Map<String, dynamic> json) => MovieResult(
        id: json['id'],
        title: json['title'] ?? '',
        posterPath: json['poster_path'],
        backdropPath: json['backdrop_path'],
        overview: json['overview'] ?? '',
        voteAverage: (json['vote_average'] ?? 0.0).toDouble(),
        voteCount: json['vote_count'] ?? 0,
        releaseDate: json['release_date'],
        genreIds: List<int>.from((json['genre_ids'] ?? []).map((x) => x)),
        popularity: (json['popularity'] ?? 0.0).toDouble(),
        adult: json['adult'] ?? false,
        originalLanguage: json['original_language'] ?? '',
        originalTitle: json['original_title'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'poster_path': posterPath,
        'backdrop_path': backdropPath,
        'overview': overview,
        'vote_average': voteAverage,
        'vote_count': voteCount,
        'release_date': releaseDate,
        'genre_ids': genreIds,
        'popularity': popularity,
        'adult': adult,
        'original_language': originalLanguage,
        'original_title': originalTitle,
      };
}
