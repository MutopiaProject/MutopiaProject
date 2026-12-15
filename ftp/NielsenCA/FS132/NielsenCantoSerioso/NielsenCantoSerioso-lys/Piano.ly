\version "2.26.0"

\include "PianoNotes.ily"
\include "HornNotes.ily"
\include "defs.ily"

instrument = "Piano"

\paper
{
  #(define page-breaking ly:page-turn-breaking)
  ragged-last-bottom = ##f
}

\book
{
  \include "Header.ily"
  \score
  {
    <<
      \new Staff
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
        \new Staff="RH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          \pianoRight
        }

        \new Dynamics = "dynamics" \pianoDynamics

        \new Staff="LH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          << \pianoLeft \pianoPedals >>
        }

        %\new Dynamics = "pedals" \pianoPedalsMvtI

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
    \header { piece = " " }
  }

  %midi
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
        \new Staff="RH"
        {
          << \pianoRight \pianoDynamics \pianoPedals >>
        }
        \new Staff="LH"
        {
          << \pianoLeft \pianoDynamics \pianoPedals >>
        }
      >>
      {
        << \midiOutline \outline >>
      }
    >>
    \midi { }
  }
}
