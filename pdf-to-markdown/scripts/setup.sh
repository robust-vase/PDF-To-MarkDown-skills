#!/usr/bin/env bash
set -euo pipefail

INSTALL_ROOT="${MINERU_SKILL_HOME:-$HOME/.local/share/mineru-skill}"
VENV_DIR="$INSTALL_ROOT/.venv"

find_existing() {
  if [[ -n "${MINERU_BIN:-}" && -x "${MINERU_BIN}" ]]; then
    printf '%s\n' "$MINERU_BIN"
    return 0
  fi
  if command -v mineru >/dev/null 2>&1; then
    command -v mineru
    return 0
  fi
  for candidate in "$HOME/.venvs/mineru/bin/mineru" "$VENV_DIR/bin/mineru"; do
    if [[ -x "$candidate" ]]; then
      printf '%s\n' "$candidate"
      return 0
    fi
  done
  return 1
}

if EXISTING="$(find_existing)"; then
  echo "MinerU ready: $EXISTING"
  "$EXISTING" --version || true
  exit 0
fi

if [[ "${1:-}" != "--install" ]]; then
  echo "MinerU was not found."
  echo "Install into an isolated environment with:"
  echo "  bash \"$0\" --install"
  echo "Or install MinerU yourself and set MINERU_BIN."
  exit 1
fi

PYTHON_BOOTSTRAP="${MINERU_BOOTSTRAP_PYTHON:-}"
if [[ -z "$PYTHON_BOOTSTRAP" ]]; then
  for candidate in python3.12 python3.11 python3; do
    if command -v "$candidate" >/dev/null 2>&1; then
      PYTHON_BOOTSTRAP="$(command -v "$candidate")"
      break
    fi
  done
fi
if [[ -z "$PYTHON_BOOTSTRAP" ]]; then
  echo "ERROR: Python 3.10+ is required." >&2
  exit 1
fi

mkdir -p "$INSTALL_ROOT"
"$PYTHON_BOOTSTRAP" -m venv "$VENV_DIR"
"$VENV_DIR/bin/python" -m pip install --upgrade pip
"$VENV_DIR/bin/python" -m pip install --upgrade mineru

echo "MinerU installed: $VENV_DIR/bin/mineru"
echo "Optional persistent setting:"
echo "  export MINERU_BIN=\"$VENV_DIR/bin/mineru\""
