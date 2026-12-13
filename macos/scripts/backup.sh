#!/usr/bin/env zsh
set -euo pipefail

readonly drive_dir="$HOME/GDrive"
readonly bucket="b2plain:andrew-apj-backup"
readonly transfers=8

if (( $# > 1 )); then
  echo "Usage: backup [takeout-directory]" >&2
  exit 1
fi

takeout_dir="${1:-}"
# Also accept a quoted path such as "~/Downloads/Takeout".
if [[ "$takeout_dir" == '~' || "$takeout_dir" == '~/'* ]]; then
  takeout_dir="$HOME${takeout_dir#\~}"
fi

if ! command -v rclone >/dev/null 2>&1; then
  echo "Backup requires rclone on PATH." >&2
  exit 1
fi
if [[ ! -d "$drive_dir" ]]; then
  echo "Source directory does not exist: $drive_dir" >&2
  exit 1
fi
if [[ -n "$takeout_dir" && ! -d "$takeout_dir" ]]; then
  echo "Takeout directory does not exist: $takeout_dir" >&2
  exit 1
fi

sync_directory() {
  echo "==> Syncing $1 to $2"
  # Mirror deletions, including any .DS_Store files previously uploaded.
  rclone sync "$1" "$2" --transfers "$transfers" --fast-list --progress \
    --exclude '.DS_Store' --delete-excluded
}

sync_directory "$drive_dir" "$bucket/drive"

# Keep paths relative to HOME. The Zsh (N) qualifier allows an empty theme glob.
config_paths=()
for file in \
  "$HOME/.zshrc" \
  "$HOME/.gitconfig" \
  "$HOME/Library/Application Support/com.mitchellh.ghostty/config" \
  "$HOME/.config/opencode/AGENTS.md" \
  "$HOME/.config/opencode/cli.json" \
  "$HOME/.config/opencode/opencode.json" \
  "$HOME/.config/opencode/opencode.jsonc" \
  "$HOME/.config/zed/settings.json" \
  "$HOME/.config/zed/themes/"*.json(N); do
  if [[ -f "$file" ]]; then
    config_paths+=("${file#"$HOME/"}")
  fi
done

if (( ${#config_paths[@]} )); then
  echo "==> Backing up macOS configuration"
  printf '%s\n' "${config_paths[@]}" | rclone copy "$HOME" "$bucket/macos" \
    --files-from-raw - --no-traverse --transfers "$transfers" --progress
else
  echo "No configuration files found; skipping macOS backup."
fi

# Takeout is the slowest transfer, so run it last.
if [[ -n "$takeout_dir" ]]; then
  sync_directory "$takeout_dir" "$bucket/takeout"
fi

echo "==> Backup complete."
