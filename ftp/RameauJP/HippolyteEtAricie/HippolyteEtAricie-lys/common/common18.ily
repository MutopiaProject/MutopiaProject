\include "italiano.ly"
\include "common/includes.ily"
\include "common/clef-key.ily"
\include "common/titling.ily"
\include "common/music-commands.ily"
\include "common/marks.ily"
\include "common/staff.ily"
\layout { incipit-width = 13.5\mm }
\include "common/layout.ily"

#(set-global-staff-size 18)


%%% Title page
%%%
\paper {
  bookTitleMarkup = \markup \when-property #'header:title \column {
  \combine \null \vspace #7
  \fill-line { \fontsize #9 \italic \fromproperty #'header:composer
}
\combine \null \vspace #1
\fill-line { \fontsize #9 \italic \fromproperty #'header:poet }
\combine \null \vspace #7
\fill-line { \fontsize #10 \fromproperty #'header:title }
\combine \null \vspace #7
\fill-line { \postscript "-20 0 moveto 40 0 rlineto stroke" }
\combine \null \vspace #7
\fill-line { \fontsize #4 \fromproperty #'header:date }
\combine \null \vspace #1
\fill-line {
  \when-property #'header:arrangement \column {
    \combine \null \vspace #4
    \fill-line { \fontsize #2 \fromproperty #'header:arrangement }
  }
}
}
scoreTitleMarkup = \markup \null
}
