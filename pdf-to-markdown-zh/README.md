# PDF to Markdown + Chinese Translation / PDF 转 Markdown + 中文翻译

### MinerU + Agent Translation

Extract English academic PDF → structured Markdown → agent translates to Chinese.

提取英文学术 PDF → 结构化 Markdown → Agent 翻译为中文。

## vs English Skill

| Feature | English skill | This skill |
|---------|:---:|:---:|
| PDF → English MD | ✅ | ✅ |
| → Chinese MD | ❌ | ✅ Agent |
| Output | `paper.md` | `paper.md` + `paper-zh.md` |

## Setup

```bash
bash scripts/setup.sh --install
```

## Usage

```bash
bash scripts/run.sh "/path/to/paper.pdf"
```

The agent will read the English MD and translate it, producing `paper-zh.md`.

## Output

```text
paper/
├── paper.md          ← English source (immutable)
├── paper-zh.md       ← Chinese translation
└── assets/           ← Figures
```

## Options

| Option | Purpose |
|--------|---------|
| `--backend pipeline` | CPU-compatible default |
| `--backend hybrid-engine` | Difficult layouts |
| `--method ocr` | Force OCR |
| `--keep-raw` | Keep debug files |
| `--overwrite` | Replace prior outputs |

## License

MIT. Wraps [MinerU](https://github.com/opendatalab/MinerU).
