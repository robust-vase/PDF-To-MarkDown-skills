#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

find_mineru() {
  if [[ -n "${MINERU_BIN:-}" && -x "${MINERU_BIN}" ]]; then
    printf '%s\n' "$MINERU_BIN"
    return 0
  fi
  if command -v mineru >/dev/null 2>&1; then
    command -v mineru
    return 0
  fi
  for candidate in \
    "$HOME/.venvs/mineru/bin/mineru" \
    "$HOME/.local/share/mineru-skill/.venv/bin/mineru"; do
    if [[ -x "$candidate" ]]; then
      printf '%s\n' "$candidate"
      return 0
    fi
  done
  return 1
}

MINERU="$(find_mineru || true)"
if [[ -z "$MINERU" ]]; then
  echo "ERROR: MinerU is not installed or not discoverable." >&2
  echo "Run: bash \"$SKILL_DIR/scripts/setup.sh\" --install" >&2
  echo "Or set MINERU_BIN=/absolute/path/to/mineru" >&2
  exit 1
fi

MINERU_DIR="$(cd "$(dirname "$MINERU")" && pwd)"
if [[ -n "${MINERU_PYTHON:-}" && -x "${MINERU_PYTHON}" ]]; then
  PYTHON="$MINERU_PYTHON"
elif [[ -x "$MINERU_DIR/python" ]]; then
  PYTHON="$MINERU_DIR/python"
elif command -v python3 >/dev/null 2>&1; then
  PYTHON="$(command -v python3)"
else
  echo "ERROR: python3 is required for output normalization." >&2
  exit 1
fi

exec "$PYTHON" "$SKILL_DIR/scripts/extract_pdf.py" --mineru-bin "$MINERU" "$@"
