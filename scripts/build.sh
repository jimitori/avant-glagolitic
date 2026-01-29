#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$ROOT/source"
OUT="$ROOT/dist"

mkdir -p "$OUT/otf" "$OUT/woff2"

# OTF
fontforge -lang=ff -c 'Open($1); Generate($2); Quit();' \
  "$SRC/avant-glagolitic.sfd" \
  "$OUT/otf/Avant-Glagolitic.otf"

# WOFF2 
fontforge -lang=ff -c 'Open($1); Generate($2); Quit();' \
  "$SRC/avant-glagolitic.sfd" \
  "$OUT/woff2/Avant-Glagolitic.woff2"

echo "Built into $OUT"
