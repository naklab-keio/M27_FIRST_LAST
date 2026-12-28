%% =========================================================
%%  修士論文の参考文献スタイル(pBibTeX 用)
%%  著者名: タイトル, 雑誌名, Vol. X, No. X, pp. XX--XX (年).
%%  並び順は引用順
%% =========================================================
ENTRY
  { author booktitle edition editor howpublished institution journal key
    note number organization pages publisher school title url volume year }
  {}
  { label }

INTEGERS { pos found nameptr numnames }
STRINGS { s names }

FUNCTION {not} { { #0 } { #1 } if$ }
FUNCTION {and} { 'skip$ { pop$ #0 } if$ }

% 項目があれば「, 」に続けて出力する
FUNCTION {out}
{ duplicate$ empty$
    'pop$
    { ", " swap$ * write$ }
  if$
}

% 「Vol.~X」のように前置きを付けて出力する(スタック: 項目 前置き)
FUNCTION {out.prefix}
{ swap$ duplicate$ empty$
    { pop$ pop$ }
    { * out }
  if$
}

% names に「,」があれば found を 1 にする(「姓, 名」の判定)
FUNCTION {find.comma}
{ #0 'found :=
  #1 'pos :=
  { names pos #1 substring$ "" = not found not and }
  { names pos #1 substring$ "," = { #1 'found := } 'skip$ if$
    pos #1 + 'pos :=
  }
  while$
}

% 和文の氏名は空白なしの「姓名」、欧文は「名 姓」にする
FUNCTION {format.names}
{ 'names :=
  find.comma
  names num.names$ 'numnames :=
  #1 'nameptr :=
  ""
  { nameptr numnames > not }
  { names nameptr "{ff }{vv }{ll}{, jj}" format.name$ 's :=
    s is.kanji.str$
      { found
          { names nameptr "{ll}{ff}" format.name$ 's := }
          { names nameptr "{ff}{ll}" format.name$ 's := }
        if$
      }
      'skip$
    if$
    names nameptr "{ll}" format.name$ "others" =
      { " et~al." * }
      { nameptr #1 > { ", " * } 'skip$ if$ s * }
    if$
    nameptr #1 + 'nameptr :=
  }
  while$
}

FUNCTION {creator}
{ author empty$
    { editor empty$
        { organization empty$ { "" } { organization } if$ }
        { editor format.names }
      if$
    }
    { author format.names }
  if$
}

FUNCTION {entry}
{ newline$
  "\bibitem{" cite$ * "}" * write$ newline$
  creator duplicate$ empty$
    'pop$
    { ": " * write$ }
  if$
  title empty$
    { "empty title in " cite$ * warning$ }
    { title write$ }
  if$
  journal out
  booktitle out
  edition out
  school out
  institution out
  publisher out
  howpublished out
  volume "Vol.~" out.prefix
  number "No.~" out.prefix
  pages "pp.~" out.prefix
  url empty$ 'skip$ { "\url{" url * "}" * out } if$
  note out
  year empty$ 'skip$ { " (" year * ")" * write$ } if$
  "." write$ newline$
}

FUNCTION {article} { entry }
FUNCTION {book} { entry }
FUNCTION {inbook} { entry }
FUNCTION {incollection} { entry }
FUNCTION {inproceedings} { entry }
FUNCTION {conference} { entry }
FUNCTION {mastersthesis} { entry }
FUNCTION {phdthesis} { entry }
FUNCTION {techreport} { entry }
FUNCTION {manual} { entry }
FUNCTION {online} { entry }
FUNCTION {misc} { entry }
FUNCTION {default.type} { entry }

READ

FUNCTION {begin.bib}
{ "\begin{thebibliography}{99}" write$ newline$ }
EXECUTE {begin.bib}

ITERATE {call.type$}

FUNCTION {end.bib}
{ newline$ "\end{thebibliography}" write$ newline$ }
EXECUTE {end.bib}
