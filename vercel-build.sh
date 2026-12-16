#!/usr/bin/env bash
set -euo pipefail

# Vercel's build image does not include the Flutter SDK.
FLUTTER_HOME="${HOME}/.cache/flutter"
if [ ! -x "${FLUTTER_HOME}/bin/flutter" ]; then
  mkdir -p "$(dirname "${FLUTTER_HOME}")"
  git clone --depth 1 --branch stable https://github.com/flutter/flutter.git "${FLUTTER_HOME}"
fi

export PATH="${FLUTTER_HOME}/bin:${PATH}"
export CI=true
flutter config --no-analytics

# Generate Flutter's web host files if this repository has not enabled web yet.
flutter create . --platforms=web --no-pub

flutter pub get
flutter build web --release
