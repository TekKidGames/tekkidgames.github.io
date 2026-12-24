#!/usr/bin/env bash
# Builds dist-studio/ for the Cloudflare Pages project `mobigames` (mobigames.pages.dev).
# Everything except the Solitaire site (served separately), tooling and repo files.
set -euo pipefail
cd "$(dirname "$0")/.."

OUT=dist-studio
rm -rf "$OUT"
mkdir -p "$OUT"

cp ./*.html app-ads.txt robots.txt sitemap.xml "$OUT/"
cp -r assets blast-puzzle "$OUT/"
mkdir -p "$OUT/vi"
find vi -mindepth 1 -maxdepth 1 ! -name solitaire -exec cp -r {} "$OUT/vi/" \;

echo "Built $OUT"
