\version "2.26.0"

\include "PianoNotes.ily"
\include "HornNotes.ily"
\include "defs.ily"

instrument = "Piano"

\paper
{
  %#(define page-breaking ly:page-turn-breaking)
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
      { \horn }
      \new PianoStaff
      <<
        \set PianoStaff.connectArpeggios = ##t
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
          << \pianoLeft \pianoPedals \outline >>
        }

        %\new Dynamics = "pedals" \pianoPedalsMvtI
      >>
    >>
    \layout
    {
      % [Convert-ly] The Dynamics context is now included by default.
      \context
      {
        \PianoStaff
        \accepts Dynamics
      }
    }
  }

  %midi
  \score
  {
    \unfoldRepeats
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
    \midi
    {
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
}
