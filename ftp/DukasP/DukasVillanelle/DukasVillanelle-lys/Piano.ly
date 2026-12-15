\include "PianoNotes.ily"
\include "HornNotes.ily"
\include "defs.ily"

\version "2.26.0"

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
    \new StaffGroup
    \with
    {
      \override SpanBar.glyph-name = #";"
    }
    {
      \new Staff = horn
      \with
      {
        fontSize = #-3
        \override StaffSymbol.staff-space = #(magstep -3)
      }
      {
        \accidentalStyle modern
        \removeWithTag #'horn \hornNotes
      }
    }
    \new PianoStaff
    <<
      \set PianoStaff.connectArpeggios = ##t
      \new Staff="RH"
      {
        \accidentalStyle modern
        \set Staff.extraNatural = ##f
        << \rightHand \outline >>
      }

      \new Dynamics = "dynamics" \pianoDynamics

      \new Staff="LH"
      {
        \accidentalStyle modern
        \set Staff.extraNatural = ##f
        \leftHand
      }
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
      \hornNotes
    }
    \new PianoStaff
    <<
      \new Staff="RH" { << \rightHand \pianoDynamics >> }
      \new Staff="LH" { << \leftHand \pianoDynamics >> }
    >>
    << \outline \midiOutline >>
  >>
  \midi { }
}
