#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-.}"
OUT_DIR="/storage/emulated/0/Download"
mkdir -p "$OUT_DIR"

FOUND=0
while IFS= read -r jar; do
  cp -v "$jar" "$OUT_DIR/"
  FOUND=1
done < <(find "$TARGET_DIR/build/libs" -maxdepth 1 -type f -name "*.jar" ! -name "*-sources.jar" ! -name "*-javadoc.jar" 2>/dev/null)

if [[ "$FOUND" -eq 0 ]]; then
  echo "No compiled JAR found in $TARGET_DIR/build/libs"
  exit 1
fi
