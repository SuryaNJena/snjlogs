#!/usr/bin/env bash
# Deploy SNJ Logs: pull, build the static site with Hugo, (re)start the Docker stack.
# Run on the server from the repository root.
set -euo pipefail
cd "$(dirname "$0")"

HUGO_BIN="${HUGO_BIN:-$HOME/.local/bin/hugo}"
if [ ! -x "$HUGO_BIN" ]; then
  HUGO_BIN="$(command -v hugo || true)"
fi
if [ -z "$HUGO_BIN" ] || [ ! -x "$HUGO_BIN" ]; then
  echo "hugo not found: install Hugo or set HUGO_BIN" >&2
  exit 1
fi
command -v sass >/dev/null 2>&1 || echo "warning: Dart Sass not in PATH; css.Sass will fail" >&2

echo "==> pull"
git fetch --prune origin
git reset --hard origin/main
git submodule update --init --recursive

echo "==> build"
"$HUGO_BIN" --minify --gc --cleanDestinationDir

echo "==> comments data"
mkdir -p data
if [ ! -f data/comments.db ] && [ -f isso/comments.db ]; then
  cp isso/comments.db data/comments.db
  echo "seeded data/comments.db from isso/comments.db"
fi

echo "==> containers"
docker compose up -d --remove-orphans

echo "==> health"
curl -fsS -o /dev/null -w 'site:      http://127.0.0.1:1313 -> %{http_code}\n' http://127.0.0.1:1313/ || true
curl -fsS -o /dev/null -w 'comments:  http://127.0.0.1:1212 -> %{http_code}\n' http://127.0.0.1:1212/js/embed.min.js || true
docker compose ps
