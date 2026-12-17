#!/usr/bin/env bash
set -euo pipefail

# Stop early if the Cloudflare build variables are missing
: "${TMDB_API_KEY:?Add TMDB_API_KEY in Cloudflare build variables}"
: "${TMDB_READ_ACCESS_TOKEN:?Add TMDB_READ_ACCESS_TOKEN in Cloudflare build variables}"

git clone --depth 1 --branch 3.50.3 https://github.com/flutter/flutter.git "$HOME/flutter"
export PATH="$HOME/flutter/bin:$PATH"

printf 'TMDB_API_KEY=%s\nTMDB_READ_ACCESS_TOKEN=%s\n' \
  "$TMDB_API_KEY" "$TMDB_READ_ACCESS_TOKEN" > .env

flutter pub get
flutter build web --release
