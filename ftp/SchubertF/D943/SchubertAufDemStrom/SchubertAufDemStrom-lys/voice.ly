\version "2.26.0"

\include "voice_notes.ily"
\include "defs.ily"

\paper
{
  #(define page-breaking ly:page-turn-breaking)
  ragged-last-bottom = ##f
}

instrument = "Voice"

\include "header.ily"

\score
{
  <<
    \new Staff
    {
      \accidentalStyle modern
      \set Score.skipBars = ##t
      \clef treble
      \new Voice = "singstimme" << \voice \outline >>
    }
    \new Lyrics \lyricsto "singstimme" {\text}
  >>
}
