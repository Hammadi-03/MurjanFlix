import 'package:equatable/equatable.dart';
import '../../model/movie_details.dart';
import '../../model/movie_videos.dart';
import '../../model/movie_credits.dart';
import '../../model/movie.dart';

abstract class DetailState extends Equatable {
  const DetailState();
  @override
  List<Object?> get props => [];
}

class DetailInitial extends DetailState {}

class DetailLoading extends DetailState {}

class DetailLoaded extends DetailState {
  final MovieDetails details;
  final MovieVideosResponse? videos;
  final MovieCredits? credits;
  final List<Movie> similar;
  final bool isInWatchlist;

  const DetailLoaded({
    required this.details,
    this.videos,
    this.credits,
    required this.similar,
    required this.isInWatchlist,
  });

  DetailLoaded copyWith({
    MovieDetails? details,
    MovieVideosResponse? videos,
    MovieCredits? credits,
    List<Movie>? similar,
    bool? isInWatchlist,
  }) {
    return DetailLoaded(
      details: details ?? this.details,
      videos: videos ?? this.videos,
      credits: credits ?? this.credits,
      similar: similar ?? this.similar,
      isInWatchlist: isInWatchlist ?? this.isInWatchlist,
    );
  }

  @override
  List<Object?> get props => [details, videos, credits, similar, isInWatchlist];
}

class DetailError extends DetailState {
  final String message;
  const DetailError(this.message);
  @override
  List<Object?> get props => [message];
}
