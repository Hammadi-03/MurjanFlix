import 'package:equatable/equatable.dart';
import '../../model/movie.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Movie> nowPlaying;
  final List<Movie> popular;
  final List<Movie> topRated;
  final List<Movie> upcoming;
  final List<Movie> trending;
  /// YouTube video key for the hero movie trailer — null if not available.
  final String? heroTrailerKey;

  const HomeLoaded({
    required this.nowPlaying,
    required this.popular,
    required this.topRated,
    required this.upcoming,
    required this.trending,
    this.heroTrailerKey,
  });

  @override
  List<Object?> get props => [
    nowPlaying, popular, topRated, upcoming, trending, heroTrailerKey,
  ];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
  @override
  List<Object?> get props => [message];
}
