#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
os=$(uname -s)
case "$os" in
  Darwin) platform=macos ;;
  *)
    echo "Unsupported operating system: $os. Only macOS is supported." >&2
    exit 1
    ;;
esac

"$repo_dir/$platform/setup.sh"

echo "==> Installing helper commands into ~/.local/bin"
bin_dir="$HOME/.local/bin"
mkdir -p "$bin_dir"
for script in "$repo_dir/$platform"/scripts/*.sh "$repo_dir"/shared/scripts/*.sh; do
  name=${script##*/}
  install -m 755 "$script" "$bin_dir/${name%.sh}"
done

echo "==> Installing OpenCode skills"
skills_dir="$HOME/.config/opencode/skills"
mkdir -p "$skills_dir"
cp -R "$repo_dir/skills/." "$skills_dir/"

echo "==> Setup complete. For a fresh Mac, follow macos/README.md to restore your settings."
