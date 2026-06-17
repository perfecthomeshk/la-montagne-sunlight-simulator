#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

port="${1:-8123}"
host="${HOST:-127.0.0.1}"
python_cmd="${PYTHON:-python3}"

echo "Serving Building Sunlight Simulator:"
echo "  Viewer: http://${host}:${port}/index.html"
echo "  Editor: http://${host}:${port}/editor.html"
echo "Press Ctrl+C to stop."

exec "$python_cmd" -m http.server "$port" --bind "$host"
