[README.md](https://github.com/user-attachments/files/36496204/README.md)
[README.md](https://github.com/user-attachments/files/36496200/README.md)<div align="center">

# 🎬 MurjanFlix

**A cross-platform movie discovery app built with Flutter and the TMDB API.**

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.14-0175C2?logo=dart&logoColor=white)
![Status](https://img.shields.io/badge/status-in%20development-orange)

</div>

## Overview

MurjanFlix is a movie discovery app in early development, built on [The Movie Database (TMDB)](https://www.themoviedb.org/). Version 1.0.0 lays the foundation: the project setup for six platforms, environment configuration and the TMDB data models. The movie browsing screens are not built yet, and the app currently opens Flutter’s starter counter screen.

## Features

**Included**

- Dart models for TMDB responses: now playing, popular, top rated, upcoming, genres, movie details and videos
- Environment-based configuration with `flutter_dotenv`
- Project targets for Android, iOS, web, Windows, macOS and Linux

**Roadmap**

- [ ] TMDB API client with error handling
- [ ] Home screen with movie categories
- [ ] Movie details and trailers
- [ ] Search and genre filtering
- [ ] Tests for models and screens

## Getting started

### Prerequisites

- Flutter with Dart SDK 3.14 or later
- A [TMDB API access token](https://www.themoviedb.org/settings/api)

### Installation

```bash
git clone https://github.com/Hammadi-03/MurjanFlix.git
cd MurjanFlix
cp .env.example .env      # then add your token to .env
flutter pub get
flutter run
```

> **Security note:** `.env` is git-ignored, but it is bundled into the app as an asset, so anyone with a build can extract the token. Before distributing the app, move TMDB requests behind your own backend.

## Project structure

```
lib/
├── main.dart     App entry point, loads .env
└── model/        TMDB response models
test/             Widget test
```

## Attribution

This product uses the TMDB API but is not endorsed or certified by TMDB.
