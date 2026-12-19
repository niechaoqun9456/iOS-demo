#!/usr/bin/env bash
set -euo pipefail

cd /tmp

FLUTTER_VERSION=3.50.3
FLUTTER_SHA256=2a6c9fef5472d4edf8ca56ac32ba9b09220146c10e07ca219cd4b7d65cb981ae
FLUTTER_URL="https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_arm64_${FLUTTER_VERSION}-stable.zip"
INSTALL_DIR="${HOME}/flutter"

if [ -x "${INSTALL_DIR}/bin/flutter" ]; then
  "${INSTALL_DIR}/bin/flutter" --version
  exit 0
fi

curl -fsSL "${FLUTTER_URL}" -o flutter.zip
echo "${FLUTTER_SHA256}  flutter.zip" | shasum -a 256 -c -
rm -rf "${INSTALL_DIR}"
unzip -q flutter.zip -d "${HOME}"
rm flutter.zip

ln -sf "${INSTALL_DIR}/bin/flutter" /opt/homebrew/bin/flutter
ln -sf "${INSTALL_DIR}/bin/dart" /opt/homebrew/bin/dart

export PATH="/opt/homebrew/bin:${PATH}"
flutter config --no-analytics
flutter precache --ios