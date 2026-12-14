# 中文版 PDF 构建脚本

把 `zh-CN/` 下的 Markdown 和中文插图排成 `zh-CN/FDE实战手册.pdf`。

```bash
bash tools/zh-pdf/build.sh            # 输出到 zh-CN/FDE实战手册.pdf
bash tools/zh-pdf/build.sh /tmp/a.pdf # 输出到别处，先预览
```

- `prep.py`：按章节顺序整理 Markdown（案例按编号自动收录），去掉相对链接和 emoji，把插图转成 JPEG（xdvipdfmx 嵌 PNG 很慢）。`zh-CN` 里有没被收录的 Markdown 会直接报错。
- `build.sh`：pandoc + Eisvogel 模板 + xelatex，字体霞鹜文楷，页眉“FDE 实战手册 ｜ 译者：杭州智慧力量 有谷智策”带链接，封面用 `cover.jpg` 铺满第一页。
- `fig.tex`：插图最高不超过版心的 74%，避免竖图独占一页。
- 中间文件放在 `$FDE_PDF_WORK`（默认 `/tmp/fde-pdf`），插图转换结果会缓存，重复构建更快。
- 依赖：python3、ImageMagick、MacTeX（xelatex）、霞鹜文楷字体，以及 `yogu-pandoc-desktop` 里自带的 pandoc、模板和过滤器（默认在 `~/Documents/Projects/yogu-pandoc-desktop`，可用 `YOGU_PANDOC_DESKTOP` 覆盖）。
