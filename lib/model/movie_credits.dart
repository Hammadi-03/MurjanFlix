class CastMember {
  final int id;
  final String name;
  final String character;
  final String? profilePath;
  final int order;

  const CastMember({
    required this.id,
    required this.name,
    required this.character,
    this.profilePath,
    required this.order,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) => CastMember(
        id: json['id'] as int,
        name: json['name'] as String,
        character: json['character'] as String? ?? '',
        profilePath: json['profile_path'] as String?,
        order: json['order'] as int? ?? 0,
      );
}

class CrewMember {
  final int id;
  final String name;
  final String job;
  final String department;
  final String? profilePath;

  const CrewMember({
    required this.id,
    required this.name,
    required this.job,
    required this.department,
    this.profilePath,
  });

  factory CrewMember.fromJson(Map<String, dynamic> json) => CrewMember(
        id: json['id'] as int,
        name: json['name'] as String,
        job: json['job'] as String? ?? '',
        department: json['department'] as String? ?? '',
        profilePath: json['profile_path'] as String?,
      );
}

class MovieCredits {
  final int id;
  final List<CastMember> cast;
  final List<CrewMember> crew;

  const MovieCredits({
    required this.id,
    required this.cast,
    required this.crew,
  });

  factory MovieCredits.fromJson(Map<String, dynamic> json) => MovieCredits(
        id: json['id'] as int,
        cast: (json['cast'] as List<dynamic>?)
                ?.map((e) => CastMember.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        crew: (json['crew'] as List<dynamic>?)
                ?.map((e) => CrewMember.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      );

  CrewMember? get director {
    try {
      return crew.firstWhere((c) => c.job.toLowerCase() == 'director');
    } catch (_) {
      return null;
    }
  }
}
