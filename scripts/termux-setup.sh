#!/usr/bin/env bash
set -euo pipefail

pkg update -y
pkg install -y git unzip zip curl openjdk-21 gradle

if [[ ! -d /storage/emulated/0/Download ]]; then
  echo "Requesting storage permission..."
  termux-setup-storage
fi

chmod +x "$(dirname "${BASH_SOURCE[0]}")/../bin/mczip"
echo "Setup complete. You can run ./bin/mczip doctor to verify."
