\version "2.26.0"

\include "defs.ily"
\include "HornNotes.ily"
\include "PianoNotes.ily"

\paper
{
  #(define page-breaking ly:page-turn-breaking)
  ragged-last-bottom = ##f
}

instrument = "Piano"
\include "Header.ily"
\score
{
  <<
    \new Staff = horn
    \with
    {
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    }
    {
      \accidentalStyle modern
      \horn
    }
    \new PianoStaff
    <<
      \set PianoStaff.connectArpeggios = ##t
      \new Staff
      {
        %NOTE: Rests and notes were too close to the barline. This is inserted
        %to correct the spacing (specifically next-note).
        \override Staff.BarLine.space-alist = #'((time-signature extra-space . 0.75) (custos minimum-space . 2.0) (clef minimum-space . 1.0) (key-signature extra-space . 1.0) (first-note fixed-space . 1.3) (next-note semi-fixed-space . 5.0) (right-edge extra-space . 0.0))
        \accidentalStyle modern
        \right
      }
      \new Dynamics = "dynamics" \dynamics
      \new Staff
      {
        \accidentalStyle modern
        \left
      }
      %\new Dynamics = "pedals" \pedals
      \outline
    >>
  >>
  \layout
  {
    % [Convert-ly] The Dynamics context is now included by default.
    \context
    {
      \PianoStaff
      \accepts Dynamics
      %\override VerticalAlignment.forced-distance = #7
    }
  }
}

\score
{
  <<
    \new Staff
    {
      \set Staff.midiInstrument = "french horn"
      \horn
    }
    \new PianoStaff
    <<
      \new Staff="RH" { << \right \dynamics >> }
      \new Staff="LH" { << \left \dynamics >> }
    >>
    << \outline >>
  >>
  \midi { }
}
