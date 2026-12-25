#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-.}"
BUILD_FILE="$TARGET_DIR/build.gradle"

if [[ -f "$BUILD_FILE" ]]; then
  cp "$BUILD_FILE" "$BUILD_FILE.bak"
  sed -i 's/vendor *= *JvmVendorSpec\.AZUL_ZULU/\/\/ vendor disabled for Termux/g' "$BUILD_FILE"
  sed -i 's/vendor *= *JvmVendorSpec\.ADOPTIUM/\/\/ vendor disabled for Termux/g' "$BUILD_FILE"
  echo "Patched toolchain vendor checks in $BUILD_FILE (backup saved as .bak)"
fi
