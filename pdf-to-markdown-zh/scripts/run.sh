#!/usr/bin/env bash
set -euo pipefail
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENV_PY="$HOME/.local/share/mineru-skill/.venv/bin/python"

if [[ ! -x "$VENV_PY" ]]; then
  echo "ERROR: MinerU environment is missing. Run setup.sh --install first." >&2
  exit 1
fi

echo "=== Step 1/2: Extracting PDF ===" >&2
exec "$VENV_PY" "$SKILL_DIR/scripts/extract_pdf.py" "$@"
