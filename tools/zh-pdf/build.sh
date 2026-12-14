#!/usr/bin/env bash
# 把 zh-CN 下的 Markdown 和中文插图排成《FDE 实战手册》PDF。
# 用法：bash tools/zh-pdf/build.sh [输出路径]
#   默认输出 zh-CN/FDE实战手册.pdf；中间文件放在 $FDE_PDF_WORK（默认 /tmp/fde-pdf）。
# 依赖：python3、ImageMagick（magick）、TeX（xelatex）、霞鹜文楷字体 LXGW WenKai，
#       以及 yogu-pandoc-desktop 里自带的 pandoc、Eisvogel 模板、lua 过滤器和 rsvg-convert（路径用 $YOGU_PANDOC_DESKTOP 覆盖）。
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
OUT="${1:-$REPO/zh-CN/FDE实战手册.pdf}"
WORK="${FDE_PDF_WORK:-/tmp/fde-pdf}"
YPD="${YOGU_PANDOC_DESKTOP:-$HOME/Documents/Projects/yogu-pandoc-desktop}"
RES="$YPD/resources"

for f in "$RES/pandoc/macos-arm64/pandoc" "$RES/templates/eisvogel/eisvogel.latex" \
         "$RES/filters/html-native.lua" "$RES/filters/svg-convert.lua" "$RES/rsvg-convert/macos-arm64/rsvg-convert"; do
  [ -e "$f" ] || { echo "缺少 $f（用 YOGU_PANDOC_DESKTOP 指向 yogu-pandoc-desktop）" >&2; exit 1; }
done

mkdir -p "$WORK/svgcache"
FDE_PDF_WORK="$WORK" python3 "$HERE/prep.py"
cp "$HERE/fig.tex" "$WORK/fig.tex"
cp "$HERE/cover.jpg" "$WORK/cover.jpg"
cat > "$WORK/cover.tex" <<TEX
\\thispagestyle{empty}
\\AddToShipoutPictureBG*{\\AtPageLowerLeft{\\includegraphics[width=\\paperwidth,height=\\paperheight]{$WORK/cover.jpg}}}
\\mbox{}
\\clearpage
TEX

export PATH="/Library/TeX/texbin:$PATH" YOGU_RSVG_CONVERT="$RES/rsvg-convert/macos-arm64/rsvg-convert" \
       YOGU_SVG_CACHE="$WORK/svgcache" YOGU_RESOURCE_PATH="$WORK/stage"

"$RES/pandoc/macos-arm64/pandoc" "$WORK"/stage/[0-9][0-9].md \
  -f markdown-markdown_in_html_blocks \
  --lua-filter="$RES/filters/html-native.lua" --lua-filter="$RES/filters/svg-convert.lua" \
  --pdf-engine=xelatex --template="$RES/templates/eisvogel/eisvogel.latex" --syntax-highlighting=idiomatic \
  -V geometry:top=1.91cm -V geometry:bottom=1.91cm -V geometry:left=1.91cm -V geometry:right=1.27cm \
  --metadata=mainfont:'LXGW WenKai' --metadata=monofont:Menlo --metadata=sansfont:'LXGW WenKai' \
  -V 'mainfontoptions=BoldFont={LXGW WenKai Medium}' -V 'sansfontoptions=BoldFont={LXGW WenKai Medium}' \
  -V 'CJKoptions=BoldFont={LXGW WenKai Medium}' \
  --metadata=CJKmainfont:'LXGW WenKai' --metadata=CJKsansfont:'LXGW WenKai' --metadata=CJKmonofont:'LXGW WenKai' \
  --metadata=title-meta:'FDE 实战手册' --metadata=author-meta:'Priyanka Vergadia' \
  -V 'header-left=\href{https://priyankavergadia.substack.com/}{FDE 实战手册}' \
  -V 'header-right=译者：\href{https://yogu.pro/}{杭州智慧力量}\ \ \href{https://compass.yogu.pro/}{有谷智策}' \
  --metadata=footer-left:'Priyanka Vergadia' --include-before-body="$WORK/cover.tex" --metadata=lang:zh-CN \
  -V book=true -V classoption=oneside --toc --toc-depth=2 --include-in-header="$WORK/fig.tex" \
  --top-level-division=chapter --resource-path="$WORK/stage" -t pdf -o "$OUT" > "$WORK/build.log" 2>&1 \
  || { tail -40 "$WORK/build.log" >&2; exit 1; }

python3 -c "import sys,fitz; d=fitz.open(sys.argv[1]); print(sys.argv[1], d.page_count, '页')" "$OUT" 2>/dev/null || ls -la "$OUT"
