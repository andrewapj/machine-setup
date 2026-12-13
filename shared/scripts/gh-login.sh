#!/usr/bin/env bash
set -euo pipefail

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI (gh) is required. Install it from https://cli.github.com/." >&2
  exit 1
fi

if ! gh auth status --hostname github.com --active; then
  gh auth login \
    --hostname github.com \
    --git-protocol https \
    --web \
    --clipboard \
    --expiring
fi

gh auth setup-git --hostname github.com

