#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-.}"
BUILD_FILE=""

if [[ -f "$TARGET_DIR/build.gradle" ]]; then
  BUILD_FILE="$TARGET_DIR/build.gradle"
elif [[ -f "$TARGET_DIR/build.gradle.kts" ]]; then
  BUILD_FILE="$TARGET_DIR/build.gradle.kts"
fi

if [[ -z "$BUILD_FILE" ]]; then
  echo "unknown"
  exit 0
fi

CONTENT="$(cat "$BUILD_FILE")"

if echo "$CONTENT" | grep -qiE "net\.neoforged|neoforge"; then
  echo "neoforge"
elif echo "$CONTENT" | grep -qiE "org\.quiltmc|quilt-loom"; then
  echo "quilt"
elif echo "$CONTENT" | grep -qiE "legacy-fabric|legacy-looming"; then
  echo "legacy-fabric"
elif echo "$CONTENT" | grep -qiE "fabric-loom|net\.fabricmc"; then
  echo "fabric"
elif echo "$CONTENT" | grep -qiE "RetroFuturaGradle|1\.7\.10|ForgeGradle"; then
  if echo "$CONTENT" | grep -qE "1\.7\.10"; then
    echo "forge-1.7.10"
  else
    echo "forge"
  fi
else
  echo "unknown"
fi
