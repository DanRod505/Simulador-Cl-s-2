#!/usr/bin/env bash
set -e
PORT=5173
cd "$(dirname "$0")"

PY="$(command -v python3 || command -v python || true)"
if [ -z "$PY" ]; then
  echo "Instale o Python 3 (https://www.python.org/downloads/)"
  exit 1
fi

$PY -m http.server "$PORT" &
SERVER_PID=$!
sleep 1
if command -v xdg-open >/dev/null 2>&1; then
  xdg-open "http://127.0.0.1:$PORT/"
else
  open "http://127.0.0.1:$PORT/"
fi
wait "$SERVER_PID"
