\score {
  \new Staff <<
    \keepWithTag #(or (*tag*) (list)) \global
    \clef "bass"
    \includeNotes #(*note-filename*)
    $(if (*instrument-name*)
         (make-music 'ContextSpeccedMusic
                     'context-type 'Staff
                     'element (make-music 'PropertySet
                                          'value (markup #:large (*instrument-name*))
                                          'symbol 'instrumentName))
         (make-music 'Music))
    $(or (*score-extra-music*) (make-music 'Music))
    \includeFigures "chiffres"
  >>
  \layout {
    indent = #(if (*instrument-name*)
                  largeindent
                  (or (*score-indent*) smallindent))
    ragged-last = #(*score-ragged*)
  }
}
