# Output Contract — Chinese Skill

Given `paper.pdf`, create `paper/`:

- `paper.md`: English Markdown (immutable source)
- `paper-zh.md`: Chinese translation
- `assets/`: Figures

## Translation Rules

- Split by `<!-- page: N -->` anchors
- Preserve all formatting, image links, HTML tables, equations
- Do NOT translate: gene names, proteins, species, DOIs, URLs, variable names
- Do NOT modify original `paper.md`
