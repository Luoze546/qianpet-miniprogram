#!/usr/bin/env sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
OUT="${1:-pet-relay.zip}"
cd "$ROOT"
zip -r "$OUT" app.js app.json app.wxss project.config.json sitemap.json custom-tab-bar components pages styles utils README.md
printf 'Created %s\n' "$OUT"
