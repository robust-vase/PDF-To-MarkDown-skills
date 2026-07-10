# PDF to Markdown — MinerU 驱动 · Agent Skills

> 🀄 中文文档（最全面） · [English docs →](README_EN.md)

两套 Claude Code / Codex Skill，将英文学术 PDF 转换为结构化 Markdown，为论文精读和翻译做好准备。

## 两个 Skill 对比

| | `pdf-to-markdown`（英文版） | `pdf-to-markdown-zh`（中文版） |
|---|---|---|
| 功能 | PDF → 英文 Markdown + 图片 | PDF → 英文 MD → 中文翻译 + 图片 |
| 翻译 | ❌ | ✅ Agent 自动翻译（默认开启，auto 模式下无需确认） |
| 适用人群 | 只需英文提取的读者 | 需要中英对照阅读的国内研究者 |
| API 依赖 | 无（纯本地） | 无（翻译靠 Agent 自身） |
| 输出 | `paper.md` + `assets/` | `paper.md` + `paper-zh.md` + `assets/` |

> 如果你只需要 PDF 转英文文本（不带翻译），直接用 `pdf-to-markdown` 即可。

---

## 快速开始

### 前置条件

- Python 3.10+（推荐 3.12）
- macOS 12.0+（Apple Silicon）或 Linux x86-64
- 约 5 GB 磁盘空间（模型 + 虚拟环境）

### 1. 安装 Skill

```bash
git clone https://github.com/YOUR_USERNAME/pdf-to-markdown-mineru.git \
  .agents/skills/pdf-to-markdown-mineru
```

### 2. 安装 MinerU

```bash
bash .agents/skills/pdf-to-markdown-mineru/pdf-to-markdown/scripts/setup.sh --install
```

在 `~/.local/share/mineru-skill/.venv/` 创建隔离环境，安装 MinerU 及其 pipeline 依赖。

### 3. 下载模型

```bash
~/.local/share/mineru-skill/.venv/bin/mineru-models-download -s huggingface -m all
```

模型约 4 GB，缓存在 `~/.cache/huggingface/`，仅需下载一次。

### 4. 使用

```bash
# 英文版：仅提取 → paper.md + assets/
bash .agents/skills/pdf-to-markdown-mineru/pdf-to-markdown/scripts/run.sh \
  "/path/to/paper.pdf"

# 中文版：提取 + 翻译 → paper.md + paper-zh.md + assets/
bash .agents/skills/pdf-to-markdown-mineru/pdf-to-markdown-zh/scripts/run.sh \
  "/path/to/paper.pdf"
```

---

## 输出结构

```
paper.pdf
paper/
├── paper.md              ← 英文原文（不可变）
├── paper-zh.md           ← 中文翻译（仅中文版 skill）
└── assets/               ← 图表
```

- 子文件夹输出，整洁不杂乱
- 默认极简：无 JSON 清单、无中间文件，最小磁盘占用
- 页锚点 `<!-- page: N -->` 精确定位
- YAML 元数据头：来源 SHA-256、提取工具、时间戳
- 图片引用为相对路径，整个文件夹可自由移动

---

## 完整选项

| 选项 | 说明 |
|------|------|
| `--backend pipeline` | 默认 CPU 兼容后端 |
| `--backend hybrid-engine` | 复杂版面（多栏、混排） |
| `--method ocr` | 扫描版 PDF 强制 OCR |
| `--manifest` | 生成 JSON 提取清单（默认不生成） |
| `--keep-raw` | 保留 MinerU 中间调试文件（默认删除） |
| `--overwrite` | 覆盖已有输出 |
| `--start-page N` | 起始页（1-based） |
| `--end-page N` | 结束页（含） |
| `--output-dir DIR` | 自定义输出目录 |

---

## 中文版翻译特性

中文版 `pdf-to-markdown-zh` 翻译**默认开启**，Agent 自动：

1. **识别论文领域**（神经科学、分子生物学、临床医学、化学、计算机科学……）
2. **使用领域匹配术语**
3. **保留不译项**：基因名（p53, KRAS）、蛋白名、物种学名、DOI、URL、变量名、代码
4. **翻译格式标记**："Fig. 1" → "图 1"，"Table 1" → "表 1"，"Supplementary" → "补充"
5. **保留所有结构**：页锚点、图片链接、LaTeX 公式、HTML 表格、参考文献

---

## 项目结构

```
pdf-to-markdown-mineru/
├── README.md                   ← 中文文档（本文件）
├── README_EN.md                ← English documentation
├── LICENSE
├── pdf-to-markdown/            ← 英文版 Skill（纯提取）
│   ├── SKILL.md
│   ├── scripts/
│   │   ├── run.sh / setup.sh / validate.sh
│   │   ├── extract_pdf.py / validate_output.py
│   └── references/
└── pdf-to-markdown-zh/         ← 中文版 Skill（提取 + 翻译）
    ├── SKILL.md
    ├── scripts/
    │   ├── run.sh              ← 提取入口（中文版特有）
    │   ├── setup.sh → symlink 复用英文版
    │   └── ...
    └── references/
```

---

## 故障排除

| 问题 | 解决方案 |
|------|----------|
| `ModuleNotFoundError: torch` | 在 venv 中执行 `pip install "mineru[pipeline]"` |
| MinerU 未找到 | 运行 `setup.sh --install` 或设置 `MINERU_BIN` |
| 模型未下载 | 运行 `mineru-models-download -s huggingface -m all` |
| 首次提取慢 | Pipeline 后端首次加载模型较慢，后续快很多 |
| 输出为空 | PDF 可能是扫描版，尝试 `--method ocr` |

---

## 致谢

- [MinerU](https://github.com/opendatalab/MinerU) — OpenDataLab 文档解析引擎
- [Agent Skills](https://agentskills.io) — 开放标准

## 许可

MIT。本 Skill 封装 [MinerU](https://github.com/opendatalab/MinerU)（OpenDataLab），MinerU 使用 [MinerU Open Source License](https://github.com/opendatalab/MinerU/blob/master/LICENSE.md)。
