#!/usr/bin/env bash
set -euo pipefail

# Stop early if the TMDB environment variables are missing
: "${TMDB_API_KEY:?Add TMDB_API_KEY in Netlify environment variables}"
: "${TMDB_READ_ACCESS_TOKEN:?Add TMDB_READ_ACCESS_TOKEN in Netlify environment variables}"

FLUTTER_VERSION="3.50.3"
FLUTTER_DIR="$HOME/flutter"

# Download the official Flutter SDK archive (git clone is not available in every build environment)
if [ ! -x "$FLUTTER_DIR/bin/flutter" ]; then
  mkdir -p "$HOME"
  curl -fsSL "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
    | tar -xJ -C "$HOME"
fi
# Flutter runs read-only git lookups against its own SDK checkout (version,
# engine revision) using `git -C <dir>` and `git -c <opt>`. Some build
# environments wrap git and reject those flags, which makes Flutter report
# version 0.0.0-unknown and fail dependency resolution. Give Flutter a small
# shim that forwards only read-only subcommands to the real git binary.
REAL_GIT=""
for candidate in /usr/bin/git /bin/git /usr/local/bin/git; do
  if [ -x "$candidate" ]; then REAL_GIT="$candidate"; break; fi
done
if [ -n "$REAL_GIT" ]; then
  SHIM_DIR="$(mktemp -d)"
  cat > "$SHIM_DIR/git" <<SHIM
#!/usr/bin/env bash
args=("\$@")
i=0
# Skip global options to find the subcommand
while [ \$i -lt \${#args[@]} ]; do
  case "\${args[\$i]}" in
    -C|-c) i=\$((i + 2)) ;;
    --no-pager|--no-optional-locks|--version) [ "\${args[\$i]}" = "--version" ] && break; i=\$((i + 1)) ;;
    *) break ;;
  esac
done
sub="\${args[\$i]:-}"
case "\$sub" in
  --version|rev-parse|log|ls-files|ls-tree|describe|hash-object|merge-base|rev-list|show|cat-file|for-each-ref)
    # hash-object only writes with -w, which is refused below
    for a in "\$@"; do [ "\$a" = "-w" ] && { echo "git shim: hash-object -w is not allowed" >&2; exit 1; }; done
    exec "$REAL_GIT" "\$@" ;;
  tag)
    next="\${args[\$((i + 1))]:-}"
    case "\$next" in ""|--points-at|-l|--list|--contains|--merged) exec "$REAL_GIT" "\$@" ;; esac
    echo "git shim: only read-only 'git tag' is allowed" >&2; exit 1 ;;
  remote)
    next="\${args[\$((i + 1))]:-}"
    case "\$next" in ""|-v|get-url|show) exec "$REAL_GIT" "\$@" ;; esac
    echo "git shim: only read-only 'git remote' is allowed" >&2; exit 1 ;;
  *)
    echo "git shim: '\$sub' is not allowed during the Flutter build" >&2
    exit 1 ;;
esac
SHIM
  chmod +x "$SHIM_DIR/git"
  export PATH="$SHIM_DIR:$PATH"
fi
export PATH="$FLUTTER_DIR/bin:$PATH"

# The app loads its config from a bundled .env asset
printf 'TMDB_API_KEY=%s\nTMDB_READ_ACCESS_TOKEN=%s\n' \
  "$TMDB_API_KEY" "$TMDB_READ_ACCESS_TOKEN" > .env

flutter config --no-analytics >/dev/null
flutter pub get
flutter build web --release
