# Avant-Glagolitic

A font project that blends 9th-century Glagolitic shapes with early 20th-century avant-garde geometry (Suprematism / Constructivism).
A key starting point was the visual rhyme between the Glagolitic letter И and El Lissitzky’s “Beat the Whites with the Red Wedge”.

## Download
- Latest release (OTF/TTF/WOFF2): https://github.com/jimitori/avant-glagolitic/releases/latest

## Source
- FontForge sources live in `source/`:
  - `source/avant-glagolitic.sfd`
  - `source/svg/` (helper drawings / glyph sources)

## Build locally
Requirements:
- FontForge
- woff2 tools (optional, for WOFF2)

Build:
```bash
./scripts/build.sh
```

### Output:
The build results will be available in:
- `dist/otf/*.otf`
- `dist/ttf/*.ttf`
- `dist/woff2/*.woff2`