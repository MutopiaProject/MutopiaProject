\version "2.26.0"
#(set-default-paper-size "letter")
#(set-global-staff-size 16)
\paper {
  #(set-paper-size "letter")
  head-separation = 1 \cm
  line-width = 16 \cm
  horizontal-shift = 0.5 \cm
  bottom-margin = 1 \cm
  obsolete-between-system-padding=#2  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)
  ragged-bottom=##t
  ragged-last-bottom=##f
}

\include "oboe1.ly"
\include "oboe2.ly"
\include "oboe3.ly"
\include "horn1.ly"
\include "horn2.ly"
\include "horn3.ly"
\include "bassoon1.ly"
\include "bassoon2.ly"
\include "bassoon3.ly"
\include "violinI1.ly"
\include "violinI2.ly"
\include "violinI3.ly"
\include "violinII1.ly"
\include "violinII2.ly"
\include "violinII3.ly"
\include "viola1.ly"
\include "viola2.ly"
\include "viola3.ly"
\include "bass1.ly"
\include "bass2.ly"
\include "bass3.ly"
\layout {
  \context {
    \Score
    \override BarNumber.extra-offset = #'(0 . 2)
    \override BarNumber.font-size = #1
    \override InstrumentName.space-alist = #'((left-edge extra-space . 2.0))
  }
  \context {
    \Staff
    \override VerticalAxisGroup.minimum-Y-extent = #'(-4 . 4)
  }
  \context {
    \StaffGroup
    \override SystemStartBracket.collapse-height = #1
  }
}
\book {
  \header {
    title="Concerto for Bassoon and Orchestra in B-flat major"
    opus = "K. 191"
    instrument = " "
    composer = \markup \center-column { "Wolfgang Amadeus Mozart" \small "(1756-1791)" }
  }


  \score {
    \relative c'
    <<
      \new StaffGroup <<
        \new Staff << { \set Staff.shortInstrumentName = #"Ob. " \oboea } >>
        \new Staff << { \set Staff.shortInstrumentName = #"Cor. " \horna } >>
      >>

      <<
        \new StaffGroup <<
          \new Staff << { \set Staff.shortInstrumentName = #"Fag.   " \bassoona } >>
        >>
        \new StaffGroup <<
          \new GrandStaff <<

            \new Staff << { \set Staff.shortInstrumentName = #"Vno. I    " \violinIa } >>
            \new Staff << { \set Staff.shortInstrumentName = #"Vno. II    " \violinIIa  } >>
          >>

          \new Staff << { \set Staff.shortInstrumentName = #"Vla.    " \violaa } >>

          \new Staff << { \set Staff.shortInstrumentName = #"Vc. e Cb. " \bassa  } >>
        >>
      >>
    >>

  }
  \score {
    \relative c'
    <<
      \new StaffGroup <<
        \new Staff << { \set Staff.shortInstrumentName = #"Ob. " \oboeb } >>
        \new Staff << { \set Staff.shortInstrumentName = #"Cor. " \hornb } >>
      >>

      <<
        \new StaffGroup <<
          \new Staff << { \set Staff.shortInstrumentName = #"Fag.   " \bassoonb } >>
        >>
        \new StaffGroup <<
          \new GrandStaff <<

            \new Staff << { \set Staff.shortInstrumentName = #"Vno. I    " \violinIb } >>
            \new Staff << { \set Staff.shortInstrumentName = #"Vno. II    " \violinIIb  } >>
          >>

          \new Staff << { \set Staff.shortInstrumentName = #"Vla.    " \violab } >>

          \new Staff << { \set Staff.shortInstrumentName = #"Vc. e Cb. " \bassb  } >>
        >>
      >>
    >>

  }
  \score {
    \relative c'
    <<
      \new StaffGroup <<
        \new Staff << { \set Staff.shortInstrumentName = #"Ob. " \oboec } >>
        \new Staff << { \set Staff.shortInstrumentName = #"Cor. " \hornc } >>
      >>

      <<
        \new StaffGroup <<
          \new Staff << { \set Staff.shortInstrumentName = #"Fag.   " \bassoonc } >>
        >>
        \new StaffGroup <<
          \new GrandStaff <<

            \new Staff << { \set Staff.shortInstrumentName = #"Vno. I    " \violinIc } >>
            \new Staff << { \set Staff.shortInstrumentName = #"Vno. II    " \violinIIc  } >>
          >>

          \new Staff << { \set Staff.shortInstrumentName = #"Vla.    " \violac } >>

          \new Staff << { \set Staff.shortInstrumentName = #"Vc. e Cb. " \bassc  } >>
        >>
      >>
    >>

  }
}
