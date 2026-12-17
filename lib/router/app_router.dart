import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/discover/discover_cubit.dart';
import '../bloc/home/home_cubit.dart';
import '../bloc/search/search_cubit.dart';
import '../bloc/watchlist/watchlist_cubit.dart';
import '../core/di/service_locator.dart';
import '../repository/movie_repository.dart';
import '../repository/watchlist_repository.dart';
import '../ui/screens/home_screen.dart';
import '../ui/screens/detail_screen.dart';
import '../ui/screens/discover_screen.dart';
import '../ui/screens/search/search_screen.dart';
import '../ui/screens/watchlist_screen.dart';
import '../ui/screens/splash/splash_screen.dart';
import '../ui/screens/main_shell.dart';

final _rootKey = GlobalKey<NavigatorState>();
final _shellKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (_, __) => const SplashScreen(),
    ),
    ShellRoute(
      navigatorKey: _shellKey,
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/home',
          builder: (_, __) => BlocProvider(
            create: (_) => HomeCubit(sl<MovieRepository>())..loadHome(),
            child: const HomeScreen(),
          ),
        ),
        GoRoute(
          path: '/discover',
          builder: (_, __) => BlocProvider(
            create: (_) =>
                DiscoverCubit(sl<MovieRepository>())..loadPopular(),
            child: const DiscoverScreen(),
          ),
        ),
        GoRoute(
          path: '/search',
          builder: (_, __) => BlocProvider(
            create: (_) => SearchCubit(sl<MovieRepository>()),
            child: const SearchScreen(),
          ),
        ),
        GoRoute(
          path: '/watchlist',
          builder: (_, __) => BlocProvider(
            create: (_) =>
                WatchlistCubit(sl<WatchlistRepository>())..loadWatchlist(),
            child: const WatchlistScreen(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/movie/:id',
      parentNavigatorKey: _rootKey,
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return DetailScreen(movieId: id);
      },
    ),
  ],
);
