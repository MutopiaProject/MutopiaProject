\include "HornNotes.ily"

\version "2.26.0"

\paper
{
  #(define page-breaking ly:page-turn-breaking)
  ragged-last-bottom = ##f
}

instrument = "Horn"

\include "Header.ily"
\score
{
  \new StaffGroup
  \with
  {
    \override SpanBar.glyph-name = #";"
  }
  {
    \new Staff = horn
    {
      \accidentalStyle modern
      \set Score.skipBars = ##t
      \clef treble
      << \hornNotes \outline >>
    }
  }
}
