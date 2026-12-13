#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || ! $1 =~ ^[0-9]{1,5}$ ]] || (( 10#$1 < 1 || 10#$1 > 65535 )); then
  echo "Usage: kill-port <port from 1 to 65535>" >&2
  exit 1
fi
port=$((10#$1))

if ! command -v lsof >/dev/null 2>&1; then
  echo "kill-port requires lsof on PATH." >&2
  exit 1
fi

listeners() {
  lsof -nP -t -iTCP:"$port" -sTCP:LISTEN "$@"
}

# lsof exits with status 1 when there are no matches.
pids=$(listeners) || [[ $? == 1 ]]
if [[ -z "$pids" ]]; then
  echo "No TCP listeners on port $port."
  exit 0
fi

while read -r pid; do
  echo "Stopping PID $pid on port $port."
  kill -TERM "$pid"
done <<< "$pids"

# Only escalate for original processes that still hold the port.
sleep 2
while read -r pid; do
  if listeners -a -p "$pid" >/dev/null; then
    echo "PID $pid is still listening; forcing termination."
    kill -KILL "$pid"
  fi
done <<< "$pids"
