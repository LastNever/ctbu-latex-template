# =============================================================================
# latexmk 配置文件
# 让 `latexmk main.tex` 自动使用 XeLaTeX + biber 完整编译
# 并把所有中间产物输出到 build/ 目录，保持源码目录整洁
# =============================================================================

# 1 = pdflatex, 4 = lualatex, 5 = xelatex
$pdf_mode = 5;

# XeLaTeX 命令：开启 SyncTeX
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';

# 总是运行 biber 处理参考文献
$bibtex_use = 2;

# 中间产物输出目录
$out_dir = 'build';
$aux_dir = 'build';

# `latexmk -c` 时清理的扩展名
$clean_ext = 'synctex.gz acn acr alg aux bbl bcf blg dvi fdb_latexmk fls glg glo gls idx ilg ind ist log lof lot out toc xdv run.xml nav snm vrb';
