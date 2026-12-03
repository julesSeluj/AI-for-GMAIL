#!/usr/bin/env bash
# Cross-platform equivalent of package.ps1 (Linux/macOS/WSL).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="$(node -p "require('$ROOT/src/manifest.json').version")"
DIST="$ROOT/dist"
ZIP="$DIST/ai-for-gmail-$VERSION.zip"
mkdir -p "$DIST"
rm -f "$ZIP"
# Exclude the SVG sources: the store only needs the PNGs.
(cd "$ROOT/src" && zip -r -q -X "$ZIP" . -x '*.svg' -x '.DS_Store' -x '*/.DS_Store')
echo "Created $ZIP"
