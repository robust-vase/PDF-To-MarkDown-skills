# Output Contract — MinerU Backend

Given `paper.pdf`, create a subfolder `paper/` containing:

- `paper.md`: normalized English Markdown / 规范化英文 Markdown
- `assets/`: MinerU-cropped figures and visual assets / MinerU 裁剪的图表
- `paper.extract.json`: extraction manifest (only with `--manifest`) / 提取清单（opt-in）
- `mineru_raw/`: MinerU intermediate/debug files only when `--keep-raw`

## Required Rules / 必要规则

1. Do not translate, summarize, rewrite, or explain.
2. Use relative local image paths: `![](assets/figure.jpg)`.
3. Do not embed base64 images.
4. Preserve equations, HTML tables, captions, footnotes, and references.
5. Insert `<!-- page: N -->` anchors whenever MinerU structured output permits.
6. Disable generated image/chart analysis by default.
7. Record the requested backend, parse method, command, render mode, output paths, image count, and warnings in the manifest.
8. Never delete an assets directory unless it carries the skill marker file `.generated-by-pdf-to-markdown-mineru`.

## Figure Policy / 图表策略

The desired asset is the visually detected figure/chart region, not every low-level embedded image object in the PDF. MinerU remains probabilistic: inspect multi-panel figures and use the retained layout/debug output when a crop is wrong.

## Simple Mode / 简洁模式

When `--simple` is passed:
- No `paper.extract.json` manifest is written
- SHA-256 source hash is skipped
- YAML frontmatter is still included in the Markdown
