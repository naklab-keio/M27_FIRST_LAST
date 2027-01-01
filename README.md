# 修士論文

慶應義塾大学大学院 理工学研究科 開放環境科学専攻の修士論文テンプレート(LaTeX)。

## ビルド

```sh
./compile.sh        # main.pdf を作る
./compile.sh clean  # 中間ファイルと main.pdf を消す
```

TeX Live(MacTeX)の `latexmk`、`platex`、`pbibtex`、`dvipdfmx` が必要。中間ファイルは `build/` に出る。

## 構成

```
.
├── main.tex         表紙情報、全体の構成、謝辞
├── reference.bib    参考文献のデータ(BibTeX)
├── thesis.bst       参考文献の表示形式
├── thesis.sty       パッケージ、余白、見出し、表紙のレイアウト
├── compile.sh       ビルドスクリプト
└── src/
    ├── abstract.tex          要旨(日本語・英語)
    ├── 01_introduction.tex   第1章
    ├── 02_chapter2.tex       第2章
    ├── 03_chapter3.tex       第3章
    ├── 04_chapter4.tex       第4章
    ├── 05_chapter5.tex       第5章
    ├── 06_chapter6.tex       第6章
    └── 07_chapter7.tex       第7章
```

## 書き方

- 表紙の情報と謝辞は `main.tex` を書き換える。
- 本文は `src/` の各ファイルに書く。
- 章を足すときは `src/` にファイルを作り、`main.tex` に `\input{src/ファイル名}` を追加する。
- 図は `figures/` を作って入れる。図・表・引用の書き方の例は `src/05_chapter5.tex` にある。
- 参考文献は `reference.bib` に BibTeX 形式で足し、本文で `\cite{キー}` を使う。
# M27_FIRST_LAST
