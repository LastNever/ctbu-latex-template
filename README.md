# ctbu-latex-template

> 重庆工商大学硕士学位论文 LaTeX 模板（示例版）

一份开箱即用的 LaTeX 论文模板，基于 `ctexbook` + XeLaTeX + biber 构建，按照学校研究生学位论文写作规范预设了页面边距、字体字号、行距、标题层级、页眉页脚、文武线、摘要、目录、参考文献等格式。内置三线表、饼图、柱状图、折线图、公式与参考文献的示例代码，可直接复制使用。

> ⚠️ 模板内容均为占位示例，不包含任何真实论文数据。请放心替换为自己的内容。

---
## 效果展示
![alt text](assets/image.png)
---

## 目录结构

```
ctbu-latex-template/
├── main.tex            # 论文主文件（封面 / 摘要 / 正文 / 参考文献 / 致谢）
├── references.bib      # 参考文献库（BibTeX）
├── .latexmkrc          # latexmk 配置：XeLaTeX + biber，产物输出到 build/
├── .vscode/
│   └── settings.json   # VSCode LaTeX Workshop 推荐配置
├── assets/             # 图片资源目录（校徽、校名、研究框架图等）
├── build/              # 编译产物（首次编译后自动生成，已加入 .gitignore）
├── .gitignore
├── LICENSE
└── README.md
```

---

## 一、环境搭建

### 1.1 安装 TeX Live（推荐完整版）

| 操作系统 | 推荐方式 |
| --- | --- |
| **Windows** | 从 [TUNA 镜像](https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/texlive/Images/) 下载 `texlive2024.iso`，挂载后以管理员身份运行 `install-tl-windows.bat`，选择 **scheme-full** 全量安装 |
| **macOS** | 安装 [MacTeX](https://tug.org/mactex/)（约 5 GB），或使用 `brew install --cask mactex` |
| **Linux** | Debian/Ubuntu：`sudo apt install texlive-full`；或下载 TeX Live 官方 `install-tl` 脚本安装 |

> 💡 国内网络建议使用 [清华 TUNA 镜像](https://mirrors.tuna.tsinghua.edu.cn/help/CTAN/) 或 [中科大镜像](https://mirrors.ustc.edu.cn/)，下载会显著加速。
>
> ❌ 不推荐使用 MiKTeX：本模板用到 `gb7714-2015`、`pgf-pie`、`ctex` 等较多宏包，TeX Live 全量安装可以避免缺包烦恼。

#### 验证安装

打开终端（Windows 用 PowerShell 或 cmd），依次运行：

```bash
xelatex --version
biber --version
latexmk --version
```

三条命令都能输出版本号即代表安装成功。如果提示找不到命令，请把 TeX Live 的 `bin` 目录加入 `PATH` 环境变量后重启终端。

### 1.2 安装中文字体

模板默认使用 Windows 自带的 **宋体 (SimSun)**、**黑体 (SimHei)**、**幼圆 (YouYuan)** 等字体（通过 `fontset=windows` 启用）。

- **Windows 用户**：无需额外操作。
- **macOS / Linux 用户**：需要手动安装 Windows 中文字体，或修改 `main.tex` 中：
  ```latex
  \documentclass[..., fontset=mac]{ctexbook}      % macOS
  \documentclass[..., fontset=fandol]{ctexbook}   % Linux 通用
  ```
  详见 [ctex 宏集文档](https://ctan.org/pkg/ctex)。

### 1.3 安装 VSCode 与扩展

1. 下载并安装 [Visual Studio Code](https://code.visualstudio.com/)；
2. 在扩展市场搜索并安装 **LaTeX Workshop**（作者：James Yu）。

> 也可以使用 TeXstudio、Overleaf 等其他编辑器，本模板对编辑器无强依赖。

---

## 二、VSCode 配置

本仓库已自带 `.vscode/settings.json`，**克隆下来直接用 VSCode 打开项目根目录即可**，无需额外配置。该配置主要做了三件事：

1. **默认编译流程**：使用 `latexmk -xelatex` 一键完成 `XeLaTeX → biber → XeLaTeX → XeLaTeX`；
2. **产物输出到 `build/`**：保持源码目录整洁，不会满地都是 `.aux` `.log`；
3. **保存自动编译**：修改 `.tex` 文件保存后自动重新编译，PDF 在右侧标签页实时预览。

> 如需关闭保存自动编译，把 `.vscode/settings.json` 中
> `"latex-workshop.latex.autoBuild.run": "onFileChange"`
> 改为 `"never"` 即可。

### 常用快捷键（LaTeX Workshop）

| 操作 | 快捷键 |
| --- | --- |
| 构建项目 | `Ctrl + Alt + B` |
| 预览 PDF（侧边栏） | `Ctrl + Alt + V` |
| 正向搜索（源码 → PDF 位置） | `Ctrl + Alt + J` |
| 反向搜索（PDF → 源码位置） | 在 PDF 中按住 `Ctrl` 点击 |
| 清理中间产物 | `Ctrl + Alt + C` |

---

## 三、构建 PDF

### 3.1 方式一：VSCode（推荐）

1. 用 VSCode 打开项目根目录；
2. 打开 `main.tex`；
3. 按 `Ctrl + Alt + B` 构建，或者点击右上角 LaTeX Workshop 的 ▶ 按钮；
4. 编译完成后，`build/main.pdf` 即为最终产物，会自动在右侧标签页打开预览。
5. 在latex源码某段内容处按 `Ctrl + Alt + J`（或右键然后选择`从光标同步SyncTex`） 可以从源码位置跳转到 PDF 的对应位置；双击 PDF 中某段内容可以反向跳转到源码对应位置。
### 3.2 方式二：命令行

在项目根目录打开终端，执行：

```bash
# 一键编译（自动决定要跑几遍 XeLaTeX、何时调 biber）
latexmk main.tex

# 清理中间产物（保留 build/main.pdf）
latexmk -c

# 完全清理（包括 PDF）
latexmk -C
```

如果不想用 `latexmk`，也可以手动逐步编译：

```bash
xelatex -synctex=1 -interaction=nonstopmode -output-directory=build main.tex
biber --output-directory=build main
xelatex -synctex=1 -interaction=nonstopmode -output-directory=build main.tex
xelatex -synctex=1 -interaction=nonstopmode -output-directory=build main.tex
```

> 至少跑 2 遍 XeLaTeX，目录、交叉引用、参考文献编号才能全部稳定下来。

---

## 四、写作指引

- `assets/` 目录下已附带学校提供的 **校徽.png**、**校名.png**，封面会自动引用。如需替换为自己的图片，保持同名覆盖即可。

### 4.1 替换封面信息

打开 `main.tex`，定位到 `% -- 封面 --` 部分，按需替换以下字段：

- 学号、论文题目、副标题
- 作者姓名、所在学院、学科专业、研究方向
- 指导教师姓名与职称
- 论文提交 / 答辩日期

### 4.2 添加新章节

在正文区域使用：

```latex
\chapter{第 X 章 章标题}            % 一级标题：三号黑体居中
\section{二级标题}                   % 四号黑体居左
\subsection{三级标题}                % 小四号黑体居左
```

### 4.3 插入图表

模板已在第二章演示了三线表、饼图、柱状图、折线图的标准写法，建议直接复制对应代码块进行修改。

### 4.4 添加参考文献

打开 `references.bib`，按 BibTeX 格式追加条目（图书、期刊、论文、在线资源等模板都已示例）；在正文里使用 `\cite{条目key}` 即可引用，参考文献章节会自动按引用顺序排列（采用国标 `gb7714-2015` 样式）。

---

## 五、常见问题

**Q1：编译报错 `Font "SimSun" not found`？**
你不是 Windows 系统。按照 1.2 节修改 `fontset` 或手动安装中文字体。

**Q2：参考文献没有出来 / 只显示 `[?]`？**
没有跑 `biber`。请确认使用 `latexmk` 或 VSCode 的预设配方，而不是单独跑一遍 `xelatex`。

**Q3：图片不显示？**
检查图片是否放在 `assets/` 目录，并确认 `\includegraphics{...}` 中的路径与文件名（含大小写）完全一致。

**Q4：想把 PDF 输出到根目录而不是 `build/`？**
删掉 `.latexmkrc` 中的 `$out_dir` 和 `$aux_dir` 两行；同时把 `.vscode/settings.json` 中的 `latex-workshop.latex.outDir` 改为 `"%DIR%"`。
