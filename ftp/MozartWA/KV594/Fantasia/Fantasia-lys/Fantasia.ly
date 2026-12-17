\version "2.6.0"
\include "global.ly"
\include "primo1.ly"
\include "primo2.ly"
\include "primo3.ly"
\include "secondo1.ly"
\include "secondo2.ly"
\include "secondo3.ly"

\score {
  \new GrandStaff <<
    \override Score.MetronomeMark #'transparent = ##t
    \context PianoStaff=primo <<
      \set PianoStaff.instrument = "primo"
      \context Staff=right {
        \clef G \adagio
        s1*0^\markup{\bold{\hspace #-4.0 Adagio.}}
        \primoRighti
        \bar "||" \break \allegro
        s1*0^\markup{\bold{\hspace #-4.0 Allegro.}}
        \primoRightii
        \bar "||" \break \adagio
        s1*0^\markup{\bold{\hspace #-4.0 Adagio.}}
        \primoRightiii
      }
      \context Dynamics=dynamicsp {
        \primoDynamicsi
        \primoDynamicsii
        \primoDynamicsiii
      }
      \context Staff=left {
        \clef G \adagio
        \primoLefti
        \bar "||" \allegro
        \primoLeftii
        \bar "||" \adagio
        \primoLeftiii
      }
    >> %end Staff "primo"
    \context PianoStaff=secondo <<
      \set PianoStaff.instrument = \markup{\column{ secondo } \hspace #1 }
      \context Staff=rightt {
        \clef F \adagio
        \secondoRighti
        \bar "||" \allegro
        \secondoRightii
        \bar "||" \adagio
        \secondoRightiii
      }
      \context Dynamics=dynamicss {
        \secondoDynamicsi
        \secondoDynamicsii
        \secondoDynamicsiii
      }
      \context Staff=leftt {
        \clef F \adagio \secondoLefti
        \bar "||" \allegro
        \secondoLeftii
        \bar "||" \adagio
        \secondoLeftiii
      }
    >> %end Staff "secondo"
  >> %end GrandStaff
  \layout { }
  \midi {
    \context {
      \type "Performer_group_performer"
      \name Dynamics
      \consists "Dynamic_performer"
    }
    \context {
      \PianoStaff
      \accepts Dynamics
    }
  }
} %end score
