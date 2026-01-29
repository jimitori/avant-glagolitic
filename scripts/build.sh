#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="$ROOT/source"
OUT_DIR="$ROOT/dist"

mkdir -p "$OUT_DIR/otf" "$OUT_DIR/ttf" "$OUT_DIR/woff2"

if ! command -v fontforge >/dev/null 2>&1; then
  echo "ERROR: fontforge is not installed (or not in PATH)."
  exit 1
fi

# woff2_compress is optional locally, required on CI for woff2
HAS_WOFF2=0
if command -v woff2_compress >/dev/null 2>&1; then
  HAS_WOFF2=1
fi

shopt -s nullglob
SFD_FILES=("$SRC_DIR"/*.sfd)

if [ ${#SFD_FILES[@]} -eq 0 ]; then
  echo "ERROR: No .sfd files found in $SRC_DIR"
  exit 1
fi

for SFD in "${SFD_FILES[@]}"; do
  BASENAME="$(basename "$SFD" .sfd)"

  echo "Building: $BASENAME"

  # Generate OTF + TTF from SFD
  fontforge -lang=ff -c \
    'Open($1); Generate($2); Generate($3); Quit();' \
    "$SFD" \
    "$OUT_DIR/otf/${BASENAME}.otf" \
    "$OUT_DIR/ttf/${BASENAME}.ttf"

  # Generate WOFF2 from TTF (if possible)
  if [ $HAS_WOFF2 -eq 1 ]; then
    TMP_TTF="$OUT_DIR/ttf/${BASENAME}.ttf"
    # woff2_compress outputs ${TMP_TTF%.*}.woff2 рядом с ttf
    woff2_compress "$TMP_TTF" >/dev/null 2>&1 || true

    if [ -f "$OUT_DIR/ttf/${BASENAME}.woff2" ]; then
      mv -f "$OUT_DIR/ttf/${BASENAME}.woff2" "$OUT_DIR/woff2/${BASENAME}.woff2"
    fi
  else
    echo "Note: woff2_compress not found; skipping woff2 for $BASENAME"
  fi
done

echo "Done. Output: $OUT_DIR"
