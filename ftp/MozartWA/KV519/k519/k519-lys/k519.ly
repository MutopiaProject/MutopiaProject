% -*- mode: LilyPond; coding: utf-8; -*-

\version "2.6.0"
\include "defs.ly"

#(set-global-staff-size 17)

\header {
  title = "Das Lied der Trennung (KV 519)"
  subtitle = "für eine Singstimme mit Begleitung des Pianoforte"
  composer = "Wolfgang Amadeus Mozart (1756-1791)"
  poet = "Gedicht von Klamer Schmidt"
  piece = "Langsam."

  mutopiatitle = "Das Lied der Trennung"
  mutopiacomposer = "MozartWA"
  mutopiaopus = "KV 519"
  mutopiainstrument = "Voice and Piano"
  date = "23th May 1787"
  source = "Breitkopf & Härtel (serie 7 n. 28)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Maurizio Tomasi"
  maintainerEmail = "zio_tom78@hotmail.com"
  maintainerWeb = "http://www.geocities.com/zio_tom78/"
  lastupdated = "2005-10-26"

  publishDate = "2005-12-09"
  mutopiaId = "642"
}

\include "melody.ly"
\include "piano.ly"
\include "lyrics.ly"

common = {
  \key f \minor
  \time 2/4
  \partial 8
}

\book {
  \score {
    <<
      \new Staff \with
      {
        fontSize = #-2
        \override StaffSymbol #'staff-space = #(magstep -2)
      }
      <<
        \set Staff.minimumVerticalExtent = #'(-2 . 2)
        \context Voice = mel {
          \set Staff.midiInstrument = #"clarinet"
          \set Staff.instrument = \markup { "Singstimme." }

          \common
          \autoBeamOff
          \melody
        }
        \lyricsto verses \new Lyrics { \stanzaI }
        \lyricsto verses \new Lyrics { \stanzaII }
        \lyricsto verses \new Lyrics { \stanzaIII }
        \lyricsto mel \new Lyrics { \stanzaIV }
      >>

      \new PianoStaff <<
        \set PianoStaff.midiInstrument = #"acoustic grand"
        \set PianoStaff.instrument = \markup { "Pianoforte." }

        \context Staff = upper { \common \upper }
        \context Dynamics = dynamics \dynamics
        \context Staff = lower <<
          \clef bass
          \common
          \lower
        >>
      >>
    >>

    \layout {
      \context {
        \type "Engraver_group_engraver"
        \name Dynamics
        \alias Voice % So that \cresc works, for example.
        \consists "Output_property_engraver"

        minimumVerticalExtent = #'(-1 . 1)
        pedalSustainStrings = #'("Ped." "*Ped." "*")
        pedalUnaCordaStrings = #'("una corda" "" "tre corde")

        \consists "Piano_pedal_engraver"
        \consists "Script_engraver"
        \consists "Dynamic_engraver"
        \consists "Text_engraver"

        \override TextScript #'font-size = #2
        \override TextScript #'font-shape = #'italic
        \override DynamicText #'extra-offset = #'(0 . 2.5)
        \override Hairpin #'extra-offset = #'(0 . 2.5)

        \consists "Skip_event_swallow_translator"

        \consists "Axis_group_engraver"
      }
      \context {
        \PianoStaff
        \accepts Dynamics
        \override VerticalAlignment #'forced-distance = #7
      }

      \context { \RemoveEmptyStaffContext }
    }

    \midi
    {
      \context {
        \type "Performer_group_performer"
        \name Dynamics
        \consists "Piano_pedal_performer"
        \consists "Span_dynamic_performer"
        \consists "Dynamic_performer"
      }
      \context {
        \PianoStaff
        \accepts Dynamics
      }
      \tempo 4 = 56
    }
  }
}
