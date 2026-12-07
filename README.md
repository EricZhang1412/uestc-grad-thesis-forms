# 电子科技大学学术学位研究生学位论文三表 LaTeX 工程

本工程将电子科技大学研究生院官方 Word 表格完整重构为模块化、可维护的 **XeLaTeX** 工程，覆盖学术学位研究生培养过程中的三份核心文档：

1. **《电子科技大学学术学位研究生学位论文开题报告表》**（`proposal.tex`）
2. **《电子科技大学学术学位研究生学位论文中期考评表》**（`midterm.tex`）
3. **《电子科技大学学术学位研究生学位论文预答辩报告表》**（`predefense.tex`）

版式规范、字体配置、宏命令风格及参考文献样式（`thesis-uestc.bst`）均参考并兼容 [bdebye/thesisuestc](https://github.com/bdebye/thesisuestc)，方便与毕业论文正文工程无缝复用公式、图表、定理环境及 BibTeX 文献库。

---

## 目录结构

```text
uestc-grad-thesis-forms/
├── uestc-form.cls                 # 共享文档类（XeLaTeX、跨平台字体、可续页边框、矢量复选框）
├── thesis-uestc.bst               # 电子科大参考文献样式（取自 bdebye/thesisuestc，LPPL 许可）
├── latexmkrc                      # latexmk 自动编译配置
├── metadata.tex                   # 三表共享元数据（学位级别、专业、学院、学号、姓名、题目、导师等）
├── proposal.tex                   # 主文件 1：开题报告表
├── midterm.tex                    # 主文件 2：中期考评表
├── predefense.tex                 # 主文件 3：预答辩报告表
├── reference.bib                  # 参考文献 BibTeX 示例库
├── publications.bib               # 阶段性研究成果 BibTeX 示例库（中期考评表可选自动生成）
├── content/
│   ├── proposal/                  # 开题报告表各页分节内容
│   │   ├── 01_research_content.tex
│   │   ├── 02_research_basis.tex
│   │   ├── 03_research_plan.tex
│   │   └── 04_review_opinion.tex
│   ├── midterm/                   # 中期考评表各页分节内容
│   │   ├── 01_completed_work.tex
│   │   ├── 02_problems_solutions.tex
│   │   └── 03_review_opinion.tex
│   └── predefense/                # 预答辩报告表各页分节内容
│       ├── 01_research_content.tex
│       ├── 02_achievements.tex
│       ├── 03_innovations_problems.tex
│       └── 04_review_opinion.tex
├── pic/                           # 插图存放目录
├── word/                          # 电子科技大学研究生院 2023 版官方原版 Word 参考模板
├── Makefile                       # Linux / macOS 一键编译脚本
└── build.ps1                      # Windows PowerShell 一键编译脚本
```

---

## 核心特性

- **一处配置，三表同步**：在 `metadata.tex` 中集中维护攻读学位级别、学科专业、学院、学号、姓名、论文题目、指导教师、课题类型与课题来源，各表仅需覆盖各自的填表日期与专属状态项。
- **真正支持“（可续页）”多页跨页**：针对 Word 表格大单元格在普通 LaTeX `tabular` 中无法跨页溢出的痛点，基于 `tcolorbox`（`breakable` + `skins`）封装了 `formbox` 与 `sideformbox`（含开题报告表左侧竖排“学位论文研究内容”标题栏），内容无论写 1 页还是 10 页均自动断页并保持边框与上方/下方表格无缝衔接。
- **跨平台极速零配置字体（含 Overleaf 免费版开箱即用）**：
  - **默认自动模式（Overleaf / Linux / TeX Live / MacTeX）**：优先检测 `./fonts/` 或根目录下的字体包（兼容 `simsun.ttc`/`simhei.ttf` 与 `bdebye/thesisuestc` 的 `fzsong.ttf`/`fzhei.ttf`/`times.ttf`），未提供时直接按文件名通过 kpathsea 加载 TeX Live/Overleaf 内置的 `FandolSong`/`FandolHei` 与 `TeX Gyre Termes`（跳过慢速系统 Fontconfig 扫描，避免 Overleaf 免费版编译超时）；
  - **本地系统字体模式**：如需直接使用 Windows 系统 `SimSun`/`SimHei`/`Times New Roman` 或 macOS `Songti SC`/`STHeiti`，可在文档类选项中加入 `windows` 或 `mac`（如 `\documentclass[proposal,windows]{uestc-form}`）。
- **矢量复选框**：复选框（`□` / `☑`）使用 TikZ 矢量绘制并随当前字号自动缩放，彻底避免不同中文字体缺失 `☑` 字形或基线错位的问题。
- **审查意见单页可打印**：三表的《审查意见》页均经过 A4 高度核算，严格控制在单页内并预留充足手写签字与盖章留白。
- **与 `thesis-uestc.cls` 高度兼容**：支持 `\citing{...}` 上标引用、`thesis-uestc.bst` 参考文献排版、`\chinesespace` 等中文符号命令及定理环境，可直接从毕业论文复制公式与文献引用。

---

## 使用与编译方法

### 1. 修改内容

1. 编辑 `metadata.tex`，填写个人及学位论文基本信息。
2. 按需编辑对应表格主文件（`proposal.tex` / `midterm.tex` / `predefense.tex`）中的填表日期及达标勾选状态。
3. 编辑 `content/<表名>/` 下对应章节的 `.tex` 文件，替换示例文字为你的实际内容；参考文献写入 `reference.bib`。

### 2. 本地编译（需安装 TeX Live / MiKTeX / MacTeX，引擎为 XeLaTeX）

- **Windows (PowerShell)**：
  ```powershell
  .\build.ps1              # 编译全部三份 PDF
  .\build.ps1 proposal     # 仅编译开题报告表
  .\build.ps1 midterm      # 仅编译中期考评表
  .\build.ps1 predefense   # 仅编译预答辩报告表
  .\build.ps1 clean        # 清理中间文件
  ```
- **Linux / macOS**：
  ```bash
  make                     # 编译全部三份 PDF
  make proposal            # 仅编译开题报告表
  make clean               # 清理中间文件
  ```
- **通用 `latexmk` 命令**：
  ```bash
  latexmk proposal.tex
  latexmk midterm.tex
  latexmk predefense.tex
  ```
- **手动编译（以含参考文献的开题报告表为例）**：
  ```bash
  xelatex proposal.tex
  bibtex proposal
  xelatex proposal.tex
  xelatex proposal.tex
  ```

### 3. Overleaf 在线编译（推荐无本地 TeX 环境时使用）

1. 可直接在 Overleaf 中选择 **New Project -> Import from GitHub** 导入本仓库，或下载本仓库源码打包为 `.zip` 后选择 **Upload Project**。
2. 点击左上角 **Menu**，将 **Compiler** 切换为 **XeLaTeX**。
3. 在 **Main document** 中选择需要导出的主文件（`proposal.tex`、`midterm.tex` 或 `predefense.tex`），点击 **Recompile** 即可生成 PDF。
4. 若希望在 Overleaf 上使用与 Windows Word 完全一致的宋体/黑体，可将 `simsun.ttc`、`simhei.ttf` 放入 `fonts/` 目录（或将 `bdebye/thesisuestc` 的 `fzsong.ttf`、`fzhei.ttf`、`times.ttf` 放入根目录），模板会自动优先加载。

---

## 常用排版技巧

- **在表格框内插图 / 插表**：因为 `formbox` 内部不支持浮动体（`figure`/`table`），请使用模板提供的非浮动环境 `formfigure` 和 `formtable` 配合 `\captionof{figure}{...}` / `\captionof{table}{...}`，保证图题与图片不分离且正常跨页。
- **控制复选框**：
  - `\degreetype{doctor}`（或 `博士` / `master` / `硕士` / 留空）
  - `\topictype{应用基础研究}`（可选 `基础研究`、`应用基础研究`、`应用研究` 或留空）
  - `\topicsource{纵向}`（可选 `纵向`、`横向`、`自拟` 或留空）
  - `\creditmet{是}`、`\achievementmet{是}`（可选 `是`、`否` 或留空）
- **开启页眉（可选）**：默认遵循官方 Word 表格样式仅显示居中页码；如需添加居中页眉，可在 `\documentclass` 选项中加入 `showheader`，例如 `\documentclass[proposal,showheader]{uestc-form}`。
- **预答辩专家组增行**：`content/predefense/04_review_opinion.tex` 默认按官方 Word 模板保留 4 行专家空栏；若博士预答辩需要 5 位专家，复制一行空栏并将 `\multirow{5}` 改为 `\multirow{6}` 即可。
