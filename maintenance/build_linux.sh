#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
command -v flutter >/dev/null || { echo "Flutter SDK is required on the build machine."; exit 1; }
if [[ ! -d linux ]]; then
  runner="$(mktemp -d)"
  trap 'rm -rf "$runner"' EXIT
  flutter create --no-pub --platforms=linux --org com.dksoftworks --project-name dk_health_manager "$runner/runner"
  cp -a "$runner/runner/linux" ./linux
  if [[ ! -f .metadata ]]; then cp "$runner/runner/.metadata" ./.metadata; fi
fi
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter build linux --release
echo "Release bundle: build/linux/<architecture>/release/bundle/"
echo "Keep the entire bundle together; native system library compatibility still needs validation."
