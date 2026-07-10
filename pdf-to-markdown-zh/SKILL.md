---
name: pdf-to-markdown-zh
description: Extract an English academic PDF with local MinerU into Markdown, then translate to Chinese. Translation is performed by the agent itself — no external API key needed. Translation is ON by default. Use when the user wants a Chinese translation of a paper.
argument-hint: "<pdf-path> [--backend pipeline|hybrid-engine] [--keep-raw] [--output-dir DIR]"
allowed-tools: Read Glob Bash
---

# PDF to Markdown + Chinese Translation

### MinerU Extraction + Agent Translation

Two-step pipeline: **extract → translate**. Translation is **enabled by default** — when Claude Code runs in auto mode, the agent automatically translates after extraction.

两步流水线：**提取 → 翻译**。翻译**默认开启**——在 auto 模式下，Agent 提取后自动翻译。

## Workflow

### Step 1: Extract

```bash
bash scripts/run.sh "/absolute/path/to/paper.pdf"
```

Runs MinerU pipeline, outputs English `paper.md` + `assets/` in a subfolder.

### Step 2: Translate (automatic)

After extraction, the agent translates the English MD to Chinese. The agent MUST:

1. **Detect the paper's field** from its title, abstract, and keywords
2. **Use domain-appropriate terminology** — the table below is a STARTING POINT, not exhaustive:

| Field | Key Terminology Sources |
|-------|------------------------|
| Neuroscience | Neuron types (pyramidal, Purkinje, dopaminergic...), brain regions, ion channels, synaptic terms |
| Molecular Biology | Gene names (keep untranslated), protein names, pathways (Wnt, Notch, mTOR...), CRISPR, knockdown/knockout |
| Clinical Medicine | Disease names (use standard Chinese), drug names (generic CN name), clinical trial phases, adverse events |
| Chemistry | IUPAC names → Chinese systematic names, reaction types, spectroscopy terms |
| Computer Science / AI | Keep: transformer, attention, embedding, gradient, backprop. Translate: architecture, training, inference |
| Ecology / Evolution | Species common names (Latin names kept), ecosystem types, phylogeny terms |
| Physics | Keep variable symbols. Translate: force, energy, field, wave, quantum |
| Mathematics | Keep: all variable names, theorem names (e.g. "Bayes' theorem" → 贝叶斯定理). Translate: proof, conjecture |

3. **Preserve all formatting** — `<!-- page: N -->` anchors, `![](assets/...)` image links, HTML tables, `$$...$$` equations, code blocks, superscript references
4. **Write `paper-zh.md`** in the same directory alongside the English source
5. **Do NOT modify** the original `paper.md` or `assets/`

### Translation Rules

- **Translate**: all body text, figure captions, table captions, section headings, abstract, figure/table labels (e.g. "Fig. 1" → "图 1")
- **Keep untranslated**: gene names, protein names, species scientific names, DOIs, URLs, variable names, code, citation numbers, author names
- **Preserve academic tone** — use formal scientific Chinese, not colloquial
- **Infer missing context** — if a term is ambiguous, use the surrounding sentences to determine the correct field-specific translation

### What to Translate vs. Keep

| Translate | Keep As-Is |
|-----------|------------|
| Body text, headings | gene/protein names (p53, KRAS, GFP) |
| Figure captions | species names (C. elegans, Drosophila) |
| "Fig. 1" → "图 1" | DOIs, URLs, accession numbers |
| "Supplementary" → "补充" | variable names, code |
| "et al." → "等人" | citation numbers <sup>1,2</sup> |
| "see Methods" → "参见方法" | chemical formulas |
| "Table 1" → "表 1" | author names |

## Output

```text
paper/
├── paper.md          ← English source (immutable)
├── paper-zh.md       ← Chinese translation
└── assets/           ← Figures
```

## Options

| Option | Description |
|--------|-------------|
| `--backend pipeline` | CPU-compatible default |
| `--backend hybrid-engine` | Difficult layouts |
| `--method ocr` | Force OCR for scanned PDFs |
| `--keep-raw` | Keep MinerU debug files |
| `--overwrite` | Replace prior outputs |

## English-Only Extraction

Use the companion `pdf-to-markdown` skill for extraction without translation.
