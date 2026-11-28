#!/usr/bin/env bash
set -e

# Per-user venv (not a shared, predictable /tmp path another account could pre-seed).
VENV="${XDG_DATA_HOME:-$HOME/.local/share}/claude-token-panel/venv"

if [ ! -x "$VENV/bin/python" ]; then
  echo "Creating venv and installing fastapi + uvicorn in $VENV ..."
  mkdir -p "$(dirname "$VENV")"
  python3 -m venv "$VENV"
  "$VENV/bin/python" -m pip install -q fastapi uvicorn
fi

echo "Starting Claude Token Panel on http://127.0.0.1:8765 ..."
exec "$VENV/bin/python" "$(dirname "$0")/main.py"
