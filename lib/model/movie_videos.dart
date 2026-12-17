class MovieVideo {
  final String id;
  final String key;
  final String name;
  final String site;
  final String type;
  final bool official;
  final String iso6391;
  final String iso31661;
  final int size;
  final String? publishedAt;

  const MovieVideo({
    required this.id,
    required this.key,
    required this.name,
    required this.site,
    required this.type,
    required this.official,
    required this.iso6391,
    required this.iso31661,
    required this.size,
    this.publishedAt,
  });

  factory MovieVideo.fromJson(Map<String, dynamic> json) => MovieVideo(
        id: json['id'] as String,
        key: json['key'] as String,
        name: json['name'] as String,
        site: json['site'] as String,
        type: json['type'] as String,
        official: json['official'] as bool? ?? false,
        iso6391: json['iso_639_1'] as String? ?? '',
        iso31661: json['iso_3166_1'] as String? ?? '',
        size: json['size'] as int? ?? 0,
        publishedAt: json['published_at'] as String?,
      );

  bool get isYoutube => site.toLowerCase() == 'youtube';
  bool get isTrailer => type.toLowerCase() == 'trailer';
}

class MovieVideosResponse {
  final int id;
  final List<MovieVideo> results;

  const MovieVideosResponse({required this.id, required this.results});

  factory MovieVideosResponse.fromJson(Map<String, dynamic> json) =>
      MovieVideosResponse(
        id: json['id'] as int,
        results: (json['results'] as List<dynamic>?)
                ?.map((e) => MovieVideo.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      );

  MovieVideo? get trailer {
    try {
      return results.firstWhere((v) => v.isYoutube && v.isTrailer && v.official);
    } catch (_) {
      try {
        return results.firstWhere((v) => v.isYoutube && v.isTrailer);
      } catch (_) {
        return results.isNotEmpty ? results.first : null;
      }
    }
  }
}
