---
name: pdf-to-markdown
description: Extract an English academic PDF with local MinerU into portable Markdown plus a sibling assets directory. Preserve source language and structure; do not translate, summarize, explain, or critique. Use when the user asks to convert, extract, or prepare an English PDF for later translation or close reading.
argument-hint: "<pdf-path> [--backend pipeline|hybrid-engine] [--manifest] [--keep-raw] [--output-dir DIR]"
allowed-tools: Read Glob Bash
---

# PDF to Markdown — MinerU Backend

Convert an English academic PDF into a faithful, structured Markdown source package. **Extraction only — no translation.**

> Need Chinese translation? Use the companion `pdf-to-markdown-zh` skill (extraction + domain-aware translation in one step).

## Boundaries

- **Extract only.** Never translate, summarize, explain, simplify, or critique.
- Preserve the original English wording as closely as MinerU permits.
- Preserve headings, paragraphs, equations, tables, captions, footnotes, references, and reading order.
- Export detected figure regions into a sibling `assets/` directory.
- Keep all Markdown image paths relative.
- Do not generate image or chart descriptions.
- Do not overwrite existing output unless `--overwrite` is passed.
- **Default: lean output** — no JSON manifest, no raw files. Minimal disk usage.

## Why MinerU

MinerU detects page-level image/chart regions and crops those regions, which is more suitable for multi-panel academic figures composed of many PDF objects. It also produces superior reading order, table parsing, and formula recognition.

## Quick Start

### 1. Install MinerU

```bash
bash "${CLAUDE_SKILL_DIR}/scripts/setup.sh" --install
```

Creates an isolated environment at `~/.local/share/mineru-skill/.venv/`.

### 2. Download Models

```bash
~/.local/share/mineru-skill/.venv/bin/mineru-models-download -s huggingface -m all
```

### 3. Extract

```bash
bash "${CLAUDE_SKILL_DIR}/scripts/run.sh" "/absolute/path/to/paper.pdf"
```

## Default Workflow

```bash
bash "${CLAUDE_SKILL_DIR}/scripts/run.sh" \
  "/absolute/path/to/paper.pdf"
```

Default behavior:
- backend: `pipeline` (CPU-compatible)
- parse method: `auto` — detect native text vs OCR
- formula parsing: enabled
- table parsing: enabled
- image/chart analysis: disabled
- output: subfolder named after the PDF stem

## Output Layout

Given `/papers/example.pdf`:

```text
/papers/
├── example.pdf
└── example/
    ├── example.md              ← English Markdown
    ├── example.extract.json    ← Manifest (only with --manifest)
    ├── assets/                 ← Figures & graphics
    └── mineru_raw/             ← Only with --keep-raw
```

## Options

| Option | Description |
|--------|-------------|
| `--backend pipeline` | Faithful, CPU-compatible default |
| `--backend hybrid-engine` | Stronger handling for difficult layouts |
| `--backend vlm-engine` | Full local VLM parsing |
| `--method auto` | Detect native text vs OCR |
| `--method txt` | Force native-text parsing |
| `--method ocr` | Force OCR parsing |
| `--effort medium\|high` | Hybrid parsing strength |
| `--start-page N` | First page, 1-based |
| `--end-page N` | Last page, 1-based and inclusive |
| `--output-dir DIR` | Destination directory |
| `--output-name NAME.md` | Output Markdown filename |
| `--assets-dir DIRNAME` | Relative assets directory name |
| `--manifest` | Generate JSON extraction manifest (opt-in) |
| `--keep-raw` | Preserve MinerU intermediate files (opt-in) |
| `--overwrite` | Replace prior skill-generated outputs |

> **Defaults minimize disk usage.** No JSON, no raw files, no SHA256 — unless you opt in.

## Validation

```bash
bash "${CLAUDE_SKILL_DIR}/scripts/validate.sh" \
  "/absolute/path/to/example.md"
```
