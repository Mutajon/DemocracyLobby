#!/usr/bin/env bash
# Copies the investor showreel (the game demos) into public/demo/ so the site serves it at /demo/.
# The source is written as a page body (Claude artifact format), so it is wrapped in a full HTML document here.
# Usage: scripts/sync-demo.sh [path/to/investor-showreel]
set -euo pipefail
SRC="${1:-$HOME/Antigravity/Pluribus/Pluribus/investor-showreel}"
DEST="$(cd "$(dirname "$0")/.." && pwd)/public/demo"
[ -f "$SRC/index.html" ] || { echo "No index.html in $SRC" >&2; exit 1; }
rm -rf "$DEST"; mkdir -p "$DEST"
cp -R "$SRC/assets" "$DEST/assets"
{
  printf '<!doctype html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><meta name="robots" content="noindex"></head><body>\n'
  cat "$SRC/index.html"
  printf '\n</body></html>\n'
} > "$DEST/index.html"
echo "Demo copied to $DEST ($(du -sh "$DEST" | cut -f1))"
