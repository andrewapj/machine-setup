#!/usr/bin/env bash
set -euo pipefail

ids=$(docker container ls -qa)
if [[ -z "$ids" ]]; then
  echo "No containers to remove."
  exit 0
fi

printf '%s\n' "$ids" | xargs docker container rm -f
