#!/bin/sh
# main.tex を pLaTeX + dvipdfmx でビルドする
#   ./compile.sh        main.pdf を作る
#   ./compile.sh clean  中間ファイルと main.pdf を消す
set -eu
cd "$(dirname "$0")"
PATH="$PATH:/Library/TeX/texbin"

if [ "${1:-}" = "clean" ]; then
  rm -rf build main.pdf
  exit 0
fi

for cmd in latexmk platex pbibtex dvipdfmx; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "エラー: $cmd が見つかりません。TeX Live(MacTeX)を入れてください。" >&2
    exit 1
  fi
done

# build/ で動く pbibtex から reference.bib と thesis.bst が見えるようにする
export BIBINPUTS="$PWD:${BIBINPUTS:-}"
export BSTINPUTS="$PWD:${BSTINPUTS:-}"

latexmk -pdfdvi -bibtex -outdir=build \
  -e '$latex = q/platex -kanji=utf8 -interaction=nonstopmode -halt-on-error -file-line-error %O %S/;' \
  -e '$bibtex = q/pbibtex -kanji=utf8 %O %B/;' \
  -e '$dvipdf = q/dvipdfmx %O -o %D %S/;' \
  main.tex

cp build/main.pdf main.pdf
echo "完成: main.pdf"
