# PDF to Markdown Skill (MinerU Edition)

A Claude Code / Codex skill that converts English academic PDFs into structured, portable Markdown. **Extraction only — no translation.**

## Features

- **Layout-aware extraction** — headings, paragraphs, equations, tables, reading order
- **Smart figure cropping** — detects multi-panel academic figures as regions
- **Page anchors** — every page marked with `<!-- page: N -->`
- **YAML frontmatter** — metadata with source hash, extraction tool, timestamps
- **Clean subfolder output** — all outputs in a dedicated folder, not scattered alongside the PDF
- **Offline** — runs entirely locally with MinerU pipeline backend

## Prerequisites

| Requirement | Minimum |
|-------------|:--:|
| Python | 3.10+ (3.12 recommended) |
| pip | 24.0+ |
| macOS | 12.0+ (Apple Silicon) |
| Linux | x86-64 |
| Disk space | ~5 GB (models + venv) |

## Installation

### 1. Install the skill

```bash
git clone https://github.com/YOUR_USERNAME/pdf-to-markdown-mineru-skill.git \
  .agents/skills/pdf-to-markdown-mineru-skill
```

### 2. Install MinerU

```bash
bash .agents/skills/pdf-to-markdown-mineru-skill/scripts/setup.sh --install
```

### 3. Download models

```bash
~/.local/share/mineru-skill/.venv/bin/mineru-models-download -s huggingface -m all
```

## Usage

### Basic extraction (lean, default)

```bash
bash scripts/run.sh "/path/to/paper.pdf"
```

Output: `paper.md` + `assets/` only.

### With manifest

```bash
bash scripts/run.sh "/path/to/paper.pdf" --manifest
```

### Hybrid backend for difficult layouts

```bash
bash scripts/run.sh "/path/to/paper.pdf" \
  --backend hybrid-engine --effort high --overwrite
```

## Output

```text
paper/
├── paper.md              ← English source
├── paper.extract.json    ← Only with --manifest
├── assets/               ← Figures
└── mineru_raw/           ← Only with --keep-raw
```

## Options

| Option | Description |
|--------|-------------|
| `--backend pipeline` | CPU-compatible default |
| `--backend hybrid-engine` | Difficult layouts |
| `--method ocr` | Force OCR |
| `--manifest` | Generate JSON manifest (opt-in) |
| `--keep-raw` | Keep MinerU debug files (opt-in) |
| `--overwrite` | Replace prior outputs |

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `ModuleNotFoundError: torch` | `pip install "mineru[pipeline]"` in the venv |
| MinerU not found | Run `setup.sh --install` or set `MINERU_BIN` |
| Models not downloaded | `mineru-models-download -s huggingface -m all` |
| Slow extraction | Models load on first run; subsequent runs are faster |
| Empty output | PDF may be scanned; try `--method ocr` |

## License

MIT. Wraps [MinerU](https://github.com/opendatalab/MinerU) (OpenDataLab).
