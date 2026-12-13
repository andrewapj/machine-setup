#!/usr/bin/env zsh
set -euo pipefail

echo "==> Updating Homebrew and installed packages"
brew update
brew upgrade -y
brew autoremove
brew cleanup
echo "==> Homebrew maintenance complete."
