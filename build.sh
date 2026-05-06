#!/usr/bin/env bash
# Builds the itch.io upload zip from index.html
# Usage: ./build.sh
# Output: dist/shape-forge.zip
set -e

SRC="index.html"
OUT_DIR="dist"
ZIP="$OUT_DIR/shape-forge.zip"

if [ ! -f "$SRC" ]; then
  echo "Error: $SRC not found. Run from the project root." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
cp "$SRC" "$OUT_DIR/index.html"

# Remove old zip so it's a clean build
rm -f "$ZIP"

# Use PowerShell on Windows (no native zip in git-bash); fall back to `zip`
if command -v zip >/dev/null 2>&1; then
  (cd "$OUT_DIR" && zip -q shape-forge.zip index.html)
else
  powershell -NoProfile -Command "Compress-Archive -Path '$OUT_DIR/index.html' -DestinationPath '$ZIP' -Force"
fi

echo "Built: $ZIP ($(du -h "$ZIP" | cut -f1))"
echo "Upload this file to https://itch.io/game/edit/[your-game-id]"
