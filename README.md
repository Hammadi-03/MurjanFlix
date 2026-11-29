[README.md](https://github.com/user-attachments/files/35565628/README.md)
# MurjanFlix

A cross-platform movie discovery app built with Flutter and the [TMDB](https://www.themoviedb.org/) API.

## What it does

- Browse **Now playing**, **Upcoming**, **Popular** and **Top rated** movies, with infinite scroll.
- Data layer is ready for search, genres, movie details and trailers (UI for these is next).
- Runs on Android, iOS, web, Windows, macOS and Linux.

## Setup

1. Get a TMDB token: <https://www.themoviedb.org/settings/api>
2. `cp .env.example .env` and set `TMDB_ACCESS_TOKEN` (or `TMDB_API_KEY`). `.env` is git-ignored.
3. `flutter pub get`
4. `flutter run`

> `.env` is bundled as an asset, so the token ships inside the app binary. Fine for development;
> for a public release, put the token behind your own backend.

## Architecture

```
lib/
  core/      config (.env), Dio factory, image URLs
  model/     immutable TMDB models (MovieSummary, MoviePage, MovieDetails, ...)
  data/      TmdbApi (HTTP) -> MovieRepository (returns Result<T> / typed Failure)
  features/  home (tabs + Cubit), details (Cubit), shared
```

State management is `flutter_bloc` (Cubits). Repositories never throw for expected
errors; they return `Ok`/`Err` and the Cubits turn those into UI state.

## Tests

```
flutter test
flutter analyze
```
