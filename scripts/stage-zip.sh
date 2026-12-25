#!/usr/bin/env bash
set -euo pipefail

ZIP_PATH="${1:-}"
OUT_DIR="${2:-$HOME/.mczip_work/$(basename "${ZIP_PATH%.zip}")}"

if [[ -z "$ZIP_PATH" || ! -f "$ZIP_PATH" ]]; then
  echo "Usage: stage-zip.sh <path/to/mod.zip> [output_dir]" >&2
  exit 1
fi

rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR"
unzip -q "$ZIP_PATH" -d "$OUT_DIR"

if [[ -f "$OUT_DIR/build.gradle" || -f "$OUT_DIR/build.gradle.kts" ]]; then
  echo "$OUT_DIR"
  exit 0
fi

SUBDIR="$(find "$OUT_DIR" -maxdepth 2 \( -name "build.gradle" -o -name "build.gradle.kts" \) -printf '%h\n' | head -n 1)"
if [[ -n "$SUBDIR" ]]; then
  echo "$SUBDIR"
else
  echo "$OUT_DIR"
fi
