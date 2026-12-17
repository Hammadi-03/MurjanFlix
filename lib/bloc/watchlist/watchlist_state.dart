import 'package:equatable/equatable.dart';
import '../../model/movie.dart';

abstract class WatchlistState extends Equatable {
  const WatchlistState();
  @override
  List<Object?> get props => [];
}

class WatchlistInitial extends WatchlistState {}

class WatchlistLoaded extends WatchlistState {
  final List<Movie> movies;
  const WatchlistLoaded(this.movies);
  @override
  List<Object?> get props => [movies];
}
