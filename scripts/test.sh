#!/usr/bin/env bash
# Installs and tests every formula of this checkout. Meant for CI: it adds the tap to the local Homebrew.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
export HOMEBREW_NO_AUTO_UPDATE=1
tap="$(brew --repository)/Library/Taps/yedoma-labs/homebrew-tap"
mkdir -p "$tap"
cp -R "$root/Formula" "$tap/"
brew trust yedoma-labs/tap
brew style "$tap"
for file in "$root"/Formula/*.rb; do
  name="yedoma-labs/tap/$(basename "$file" .rb)"
  brew install "$name"
  brew test "$name"
done
