\version "2.26.0"

\include "PianoMvtI.ily"
\include "PianoMvtII.ily"
\include "PianoMvtIII.ily"
\include "HornMvtI.ily"
\include "HornMvtII.ily"
\include "HornMvtIII.ily"
\include "defs.ily"

instrument = "Piano"

\paper
{
  obsolete-between-system-padding = #0.1  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)
  %obsolete-between-system-space = #0.1  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)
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
      { \hornMvtI }
      \new PianoStaff
      <<
        \new Staff="RH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          \pianoRightMvtI
        }

        \new Dynamics = "dynamics" \pianoDynamicsMvtI

        \new Staff="LH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          << \pianoLeftMvtI \pianoPedalsMvtI >>
        }

        %\new Dynamics = "pedals" \pianoPedalsMvtI

        \outlineMvtI
      >>
    >>
    \layout
    {
      % [Convert-ly] The Dynamics context is now included by default.
      \context
      {
        \PianoStaff
        \accepts Dynamics
        \override VerticalAlignment.forced-distance = #7
      }
    }
  }

  %-----------------------------------------------------------------------------

  \score
  {
    <<
      \new Staff
      \with
      {
        fontSize = #-3
        \override StaffSymbol.staff-space = #(magstep -3)
      }
      { \hornMvtII }
      \new PianoStaff
      <<
        \new Staff="RH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          \pianoRightMvtII
        }

        \new Dynamics = "dynamics" \pianoDynamicsMvtII

        \new Staff="LH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          << \pianoLeftMvtII \pianoPedalsMvtII >>
        }

        %\new Dynamics = "pedals" \pianoPedalsMvtII

        \outlineMvtII
      >>
    >>
    \layout
    {
      % [Convert-ly] The Dynamics context is now included by default.
      \context
      {
        \PianoStaff
        \accepts Dynamics
        \override VerticalAlignment.forced-distance = #7
      }
    }
  }

  %-----------------------------------------------------------------------------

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
        << \hornMvtIII \outlineMvtIII >>
      }
      \new PianoStaff
      <<
        \new Staff="RH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          << \outlineMvtIII \pianoRightMvtIII >>
        }

        \new Dynamics = "dynamics" \pianoDynamicsMvtIII

        \new Staff="LH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          << \outlineMvtIII \pianoLeftMvtIII \pianoPedalsMvtIII >>
        }

        %\new Dynamics = "pedals" \pianoPedalsMvtIII

      >>
    >>
    \layout
    {
      % [Convert-ly] The Dynamics context is now included by default.
      \context
      {
        \PianoStaff
        \accepts Dynamics
        \override VerticalAlignment.forced-distance = #7
      }
    }
  }

  %-----------------------------------------------------------------------------

  %midi
  \score
  {
    <<
      \new Staff
      {
        \set Staff.midiInstrument = "french horn"
        \hornMvtI
        \hornMvtII
        \hornMvtIII
      }
      \new PianoStaff
      <<
        \new Staff="RH"
        {
          << \pianoRightMvtI \pianoDynamicsMvtI \pianoPedalsMvtI >>
          << \pianoRightMvtII \pianoDynamicsMvtII \pianoPedalsMvtII >>
          << \pianoRightMvtIII \pianoDynamicsMvtIII \pianoPedalsMvtIII >>
        }
        \new Staff="LH"
        {
          << \pianoLeftMvtI \pianoDynamicsMvtI \pianoPedalsMvtI >>
          << \pianoLeftMvtII \pianoDynamicsMvtII \pianoPedalsMvtII >>
          << \pianoLeftMvtIII \pianoDynamicsMvtIII \pianoPedalsMvtIII >>
        }
      >>
      {
        << \midiOutlineMvtI \outlineMvtI >>
        << \midiOutlineMvtII \outlineMvtII >>
        << \midiOutlineMvtIII \outlineMvtIII >>
      }
    >>
    \midi { }
  }
}
