# PDF to Markdown — MinerU-Powered Agent Skill

> [中文文档](README.md)

A Claude Code / Codex Skill that converts English academic PDFs into structured, portable Markdown. **Extraction only — no translation, no external API.**

---

## Features

- **Layout-aware extraction** — headings, paragraphs, equations, tables, reading order preserved
- **Smart figure cropping** — MinerU detects multi-panel academic figures as regions
- **Page anchors** — every page marked with `<!-- page: N -->`
- **YAML frontmatter** — source hash, extraction tool, timestamps
- **Clean subfolder output** — everything in one folder, not scattered alongside the PDF
- **Offline** — runs entirely locally, no API keys needed
- **Lean by default** — no JSON manifest, no raw debug files

---

## Quick Start

### Prerequisites

- Python 3.10+ (3.12 recommended)
- macOS 12.0+ (Apple Silicon) or Linux x86-64
- ~5 GB disk (models + virtual environment)

### 1. Install the skill

```bash
git clone https://github.com/YOUR_USERNAME/pdf-to-markdown-mineru.git \
  .agents/skills/pdf-to-markdown-mineru
```

### 2. Install MinerU

```bash
bash .agents/skills/pdf-to-markdown-mineru/pdf-to-markdown/scripts/setup.sh --install
```

Creates an isolated environment at `~/.local/share/mineru-skill/.venv/`.

### 3. Download MinerU models

```bash
~/.local/share/mineru-skill/.venv/bin/mineru-models-download -s huggingface -m all
```

Models (~4 GB) are cached under `~/.cache/huggingface/`. One-time download.

### 4. Extract

```bash
bash .agents/skills/pdf-to-markdown-mineru/pdf-to-markdown/scripts/run.sh \
  "/path/to/paper.pdf"
```

---

## Output

```
paper.pdf
paper/
├── paper.md              ← English Markdown
└── assets/               ← Figures (28 images for a typical 16-page paper)
```

- Page anchors: `<!-- page: N -->`
- YAML frontmatter with extraction metadata
- Portable: all image paths are relative

---

## Options

| Option | Description |
|--------|-------------|
| `--backend pipeline` | CPU-compatible default |
| `--backend hybrid-engine` | Difficult layouts (multi-column, mixed) |
| `--method ocr` | Force OCR for scanned/image PDFs |
| `--manifest` | Generate JSON manifest (opt-in, off by default) |
| `--keep-raw` | Keep MinerU intermediate files (opt-in, off by default) |
| `--overwrite` | Replace prior outputs |
| `--start-page N` | First page (1-based) |
| `--end-page N` | Last page, inclusive |

---

## Repo Layout

```
pdf-to-markdown-mineru/
├── README.md                ← Chinese docs
├── README_EN.md             ← This file
├── LICENSE                  ← MIT
└── pdf-to-markdown/         ← The skill
    ├── SKILL.md
    ├── scripts/
    │   ├── run.sh
    │   ├── setup.sh
    │   ├── validate.sh
    │   ├── extract_pdf.py
    │   └── validate_output.py
    └── references/
        └── output-contract.md
```

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `ModuleNotFoundError: torch` | `pip install "mineru[pipeline]"` in the venv |
| MinerU not found | Run `setup.sh --install` or set `MINERU_BIN` |
| Models missing | `mineru-models-download -s huggingface -m all` |
| Slow first run | Pipeline loads models on first run; subsequent runs are fast |
| Empty output | PDF may be scanned; try `--method ocr` |

---

## Credits

- [MinerU](https://github.com/opendatalab/MinerU) by OpenDataLab — the parsing engine
- [Agent Skills](https://agentskills.io) — the open standard

## License

MIT. This skill wraps [MinerU](https://github.com/opendatalab/MinerU) which uses the [MinerU Open Source License](https://github.com/opendatalab/MinerU/blob/master/LICENSE.md).
