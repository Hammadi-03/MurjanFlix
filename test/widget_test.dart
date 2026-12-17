import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:murjan_film/bloc/home/home_cubit.dart';
import 'package:murjan_film/bloc/home/home_state.dart';
import 'package:murjan_film/bloc/watchlist/watchlist_cubit.dart';
import 'package:murjan_film/bloc/watchlist/watchlist_state.dart';
import 'package:murjan_film/core/theme/app_theme.dart';
import 'package:murjan_film/model/movie.dart';
import 'package:murjan_film/ui/screens/home_screen.dart';
import 'package:murjan_film/ui/screens/watchlist_screen.dart';
import 'package:murjan_film/ui/widgets/movie_card.dart';

class MockHomeCubit extends Mock implements HomeCubit {}

class MockWatchlistCubit extends Mock implements WatchlistCubit {}

void main() {
  const sampleMovie = Movie(
    id: 550,
    title: 'Fight Club',
    originalTitle: 'Fight Club',
    originalLanguage: 'en',
    overview: 'Overview',
    voteAverage: 8.4,
    voteCount: 28000,
    popularity: 65.5,
    releaseDate: '1999-10-15',
    adult: false,
    video: false,
    genreIds: [18],
  );

  testWidgets('MovieCard renders title, rating, and release year',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        home: const Scaffold(
          body: MovieCard(movie: sampleMovie),
        ),
      ),
    );

    expect(find.text('Fight Club'), findsOneWidget);
    expect(find.text('8.4'), findsOneWidget);
    expect(find.text('1999'), findsOneWidget);
  });

  testWidgets('HomeScreen renders sections when HomeLoaded', (tester) async {
    final mockCubit = MockHomeCubit();
    when(() => mockCubit.stream).thenAnswer((_) => const Stream.empty());
    when(() => mockCubit.state).thenReturn(
      const HomeLoaded(
        nowPlaying: [sampleMovie],
        popular: [sampleMovie],
        topRated: [sampleMovie],
        upcoming: [sampleMovie],
        trending: [sampleMovie],
      ),
    );
    when(() => mockCubit.loadHome()).thenAnswer((_) async {});

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        home: BlocProvider<HomeCubit>.value(
          value: mockCubit,
          child: const HomeScreen(),
        ),
      ),
    );

    expect(find.text('🎬 Now Playing'), findsOneWidget);
    expect(find.text('🔥 Popular'), findsOneWidget);
    expect(find.text('⭐ Top Rated'), findsOneWidget);
    expect(find.text('🎟️ Upcoming'), findsOneWidget);
  });

  testWidgets('WatchlistScreen renders empty state when list is empty',
      (tester) async {
    final mockCubit = MockWatchlistCubit();
    when(() => mockCubit.stream).thenAnswer((_) => const Stream.empty());
    when(() => mockCubit.state).thenReturn(const WatchlistLoaded([]));
    when(() => mockCubit.loadWatchlist()).thenReturn(null);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        home: BlocProvider<WatchlistCubit>.value(
          value: mockCubit,
          child: const WatchlistScreen(),
        ),
      ),
    );

    expect(find.text('Your watchlist is empty'), findsOneWidget);
    expect(find.text('Discover Movies'), findsOneWidget);
  });
}
