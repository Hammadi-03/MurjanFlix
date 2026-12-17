import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/dio_client.dart';
import '../../repository/movie_repository.dart';
import '../../repository/watchlist_repository.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Core
  sl.registerLazySingleton<Dio>(() => DioClient.create());

  // SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  // Repositories
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepository(sl<Dio>()),
  );
  sl.registerLazySingleton<WatchlistRepository>(
    () => WatchlistRepository(sl<SharedPreferences>()),
  );
}
