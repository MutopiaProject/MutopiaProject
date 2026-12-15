\version "2.26.0"

\include "defs.ily"
\include "horn_notes.ily"
\include "violin_notes.ily"
\include "viola1_notes.ily"
\include "viola2_notes.ily"
\include "cello_notes.ily"

\paper
{
  %#(define page-breaking ly:minimal-breaking)
  %#(define page-breaking ly:page-turn-breaking)
  ragged-last-bottom = ##f
  obsolete-between-system-space = 0.5\cm  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)
  obsolete-between-system-padding = #0  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)
  page-limit-inter-system-space = ##t
  page-limit-inter-system-space-factor = 1.5
}

#(set-global-staff-size 16)

instrument = "Score"

spacerIItoIII = {s8*3}

\book
{
  \include "header.ily"
  \score
  {
    \new StaffGroup
    <<
      \new Staff
      {
        \set Staff.instrumentName = "Horn"
        %\set Staff.shortInstrumentName = "Hn."
        << \hornMvtI \outlineMvtI >>
      }
      \new Staff
      {
        \set Staff.instrumentName = "Violin"
        %\set Staff.shortInstrumentName = "Vl."
        \violinMvtI
      }
      \new Staff
      {
        \set Staff.instrumentName = "Viola I"
        %\set Staff.shortInstrumentName = "Va.I"
        \violaOneMvtI
      }
      \new Staff
      {
        \set Staff.instrumentName = "Viola II"
        %\set Staff.shortInstrumentName = "Va.II"
        \violaTwoMvtI
      }
      \new Staff
      {
        \set Staff.instrumentName = "Cello"
        %\set Staff.shortInstrumentName = "Vc."
        \celloMvtI
      }
    >>
  }
  \score
  {
    \new StaffGroup
    <<
      \new Staff
      {
        \set Staff.instrumentName = "Horn"
        %\set Staff.shortInstrumentName = "Hn."
        << \hornMvtII \outlineMvtII >>
      }
      \new Staff
      {
        \set Staff.instrumentName = "Violin"
        %\set Staff.shortInstrumentName = "Vl."
        \violinMvtII
      }
      \new Staff
      {
        \set Staff.instrumentName = "Viola I"
        %\set Staff.shortInstrumentName = "Va.I"
        \violaOneMvtII
      }
      \new Staff
      {
        \set Staff.instrumentName = "Viola II"
        %\set Staff.shortInstrumentName = "Va.II"
        \violaTwoMvtII
      }
      \new Staff
      {
        \set Staff.instrumentName = "Cello"
        %\set Staff.shortInstrumentName = "Vc."
        \celloMvtII
      }
    >>
  }
  \score
  {
    \new StaffGroup
    <<
      \new Staff
      {
        \set Staff.instrumentName = "Horn"
        %\set Staff.shortInstrumentName = "Hn."
        << \hornMvtIII \outlineMvtIII >>
      }
      \new Staff
      {
        \set Staff.instrumentName = "Violin"
        %\set Staff.shortInstrumentName = "Vl."
        \violinMvtIII
      }
      \new Staff
      {
        \set Staff.instrumentName = "Viola I"
        %\set Staff.shortInstrumentName = "Va.I"
        \violaOneMvtIII
      }
      \new Staff
      {
        \set Staff.instrumentName = "Viola II"
        %\set Staff.shortInstrumentName = "Va.II"
        \violaTwoMvtIII
      }
      \new Staff
      {
        \set Staff.instrumentName = "Cello"
        %\set Staff.shortInstrumentName = "Vc."
        \celloMvtIII
      }
    >>
  }

  \score
  {
    <<
      \new Staff
      {
        << \outlineMvtI \midiOutlineMvtI >>
        << \outlineMvtII \midiOutlineMvtII >>
        \spacerIItoIII
        << \outlineMvtIII \midiOutlineMvtIII >>
      }
      \new Staff
      {
        \set Staff.midiInstrument = "french horn"
        \hornMvtI
        \hornMvtII
        \spacerIItoIII
        \hornMvtIII
      }
      \new Staff
      {
        \set Staff.midiInstrument = "string ensemble 1"
        \violinMvtI
        \violinMvtII
        \spacerIItoIII
        \violinMvtIII
      }
      \new Staff
      {
        \set Staff.midiInstrument = "string ensemble 1"
        \violaOneMvtI
        \violaOneMvtII
        \spacerIItoIII
        \violaOneMvtIII
      }
      \new Staff
      {
        \set Staff.midiInstrument = "string ensemble 1"
        \violaTwoMvtI
        \violaTwoMvtII
        \spacerIItoIII
        \violaTwoMvtIII
      }
      \new Staff
      {
        \set Staff.midiInstrument = "string ensemble 1"
        \celloMvtI
        \celloMvtII
        \spacerIItoIII
        \celloMvtIII
      }
    >>
    \midi {}
  }
}
