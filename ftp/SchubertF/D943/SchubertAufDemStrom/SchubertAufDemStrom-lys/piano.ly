\version "2.26.0"

\include "horn_notes.ily"
\include "voice_notes.ily"
\include "piano_notes.ily"
\include "defs.ily"

instrument = "Piano"

\paper
{
  %obsolete-between-system-space = #0.0  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)
  %obsolete-between-system-padding = #0.0  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)
  ragged-last-bottom = ##f
  %ragged-bottom = ##f
  system-count = 66
}

#(set-global-staff-size 18)

\book
{
  \include "header.ily"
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
        \set Staff.midiInstrument = "french horn"
        \set Staff.instrumentName = "Horn in E"
        \accidentalStyle modern
        \horn
      }
      \new Staff
      \with
      {
        fontSize = #-3
        \override StaffSymbol.staff-space = #(magstep -3)
      }
      {
        \set Staff.midiInstrument = "voice oohs"
        \set Staff.instrumentName = "Voice"
        \accidentalStyle modern
        \new Voice = "singstimme" \voice
      }
      \new Lyrics \lyricsto "singstimme"
      {
        \override Score.LyricText.font-size = #-0.5
        \text
      }
      \new PianoStaff
      <<
        \set PianoStaff.instrumentName = "Piano"
        \new Staff="RH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          << \right \dynamics >>
        }

        %\new Dynamics = "dynamics" \dynamics

        \new Staff="LH"
        {
          \accidentalStyle modern
          \set Staff.extraNatural = ##f
          << \left \pedals \outline >>
        }

        %\new Dynamics = "pedals" \pedals
      >>
    >>
    \layout { }
    \midi
    {
      \tempo 4 = 108
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
}
