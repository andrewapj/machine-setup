#!/usr/bin/env zsh
set -euo pipefail

macos_dir="${0:A:h}"
if ! command -v brew >/dev/null 2>&1; then
  echo "Install Homebrew from https://brew.sh/ and add brew to your PATH before running setup." >&2
  exit 1
fi

echo "==> Installing macOS packages with Homebrew"
brew bundle install --verbose --file="$macos_dir/Brewfile"
