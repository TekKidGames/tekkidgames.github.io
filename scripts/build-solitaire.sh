#!/usr/bin/env bash
# Builds dist-solitaire/ for the Cloudflare Pages project serving solitaire.tekkid.com.
# Source files are NOT modified; CSS paths are rewritten in the copies only.
set -euo pipefail
cd "$(dirname "$0")/.."

OUT=dist-solitaire
rm -rf "$OUT"
mkdir -p "$OUT/vi"

cp -r solitaire/. "$OUT/"          # includes _redirects, _headers, .well-known
cp -r assets "$OUT/assets"
cp -r vi/solitaire/. "$OUT/vi/"

# Root pages: ../assets/style.css -> ./assets/style.css
find "$OUT" -maxdepth 1 -name '*.html' -exec sed -i 's#\.\./assets/style\.css#./assets/style.css#g' {} +
# VI pages: ../../assets/style.css -> ../assets/style.css
find "$OUT/vi" -name '*.html' -exec sed -i 's#\.\./\.\./assets/style\.css#../assets/style.css#g' {} +

echo "Built $OUT"
