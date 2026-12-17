import 'dart:convert';

// Trending model — mirrors /trending/movie/{time_window}
Trending trendingFromJson(String str) => Trending.fromJson(json.decode(str));
String trendingToJson(Trending data) => json.encode(data.toJson());

class Trending {
  final int page;
  final List<TrendingResult> results;
  final int totalPages;
  final int totalResults;

  Trending({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory Trending.fromJson(Map<String, dynamic> json) => Trending(
        page: json['page'] ?? 1,
        results: List<TrendingResult>.from(
            (json['results'] as List).map((x) => TrendingResult.fromJson(x))),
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

class TrendingResult {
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
  final String mediaType;

  TrendingResult({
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
    required this.mediaType,
  });

  factory TrendingResult.fromJson(Map<String, dynamic> json) => TrendingResult(
        id: json['id'],
        title: json['title'] ?? json['name'] ?? '',
        posterPath: json['poster_path'],
        backdropPath: json['backdrop_path'],
        overview: json['overview'] ?? '',
        voteAverage: (json['vote_average'] ?? 0.0).toDouble(),
        voteCount: json['vote_count'] ?? 0,
        releaseDate: json['release_date'],
        genreIds: List<int>.from((json['genre_ids'] ?? []).map((x) => x)),
        popularity: (json['popularity'] ?? 0.0).toDouble(),
        mediaType: json['media_type'] ?? 'movie',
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
        'media_type': mediaType,
      };
}
