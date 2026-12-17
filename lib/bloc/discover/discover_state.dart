import 'package:equatable/equatable.dart';
import '../../model/movie.dart';
import '../../model/movie_details.dart';

abstract class DiscoverState extends Equatable {
  const DiscoverState();
  @override
  List<Object?> get props => [];
}

class DiscoverInitial extends DiscoverState {}

class DiscoverLoading extends DiscoverState {}

class DiscoverLoaded extends DiscoverState {
  final List<Movie> movies;
  final List<Genre> genres;
  final int currentPage;
  final bool hasMore;
  final String? activeQuery;
  final int? activeGenreId;

  const DiscoverLoaded({
    required this.movies,
    this.genres = const [],
    required this.currentPage,
    required this.hasMore,
    this.activeQuery,
    this.activeGenreId,
  });

  DiscoverLoaded copyWith({
    List<Movie>? movies,
    List<Genre>? genres,
    int? currentPage,
    bool? hasMore,
    String? activeQuery,
    int? activeGenreId,
    bool clearGenre = false,
    bool clearQuery = false,
  }) {
    return DiscoverLoaded(
      movies: movies ?? this.movies,
      genres: genres ?? this.genres,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      activeQuery: clearQuery ? null : (activeQuery ?? this.activeQuery),
      activeGenreId: clearGenre ? null : (activeGenreId ?? this.activeGenreId),
    );
  }

  @override
  List<Object?> get props =>
      [movies, genres, currentPage, hasMore, activeQuery, activeGenreId];
}

class DiscoverError extends DiscoverState {
  final String message;
  const DiscoverError(this.message);
  @override
  List<Object?> get props => [message];
}
