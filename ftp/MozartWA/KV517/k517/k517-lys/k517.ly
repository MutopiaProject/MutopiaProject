% -*- mode: LilyPond; coding: utf-8; -*-

\version "2.6.0"
\include "defs.ly"

#(set-global-staff-size 17)

\header {
  title = "Die Alte (KV 517)"
  subtitle = "für eine Singstimme mit Begleitung des Pianoforte"
  composer = "Wolfgang Amadeus Mozart (1756-1791)"
  poet = "Gedicht von Friedr. von Hagedorn"
  piece = "Ein bischen durch die Nase (a bit through the nose)."

  mutopiatitle = "Die Alte"
  mutopiacomposer = "MozartWA"
  mutopiaopus = "KV 517"
  mutopiainstrument = "Voice and Piano"
  date = "18th May 1787"
  source = "Breitkopf & Härtel (serie 7 n. 26)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Maurizio Tomasi"
  maintainerEmail = "zio_tom78@hotmail.com"
  maintainerWeb = "http://www.geocities.com/zio_tom78/"
  lastupdated = "2005-10-26"

  publishDate = "2005-12-09"
  mutopiaId = "343"
}

\include "melody.ly"
\include "piano.ly"
\include "lyrics.ly"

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

          \autoBeamOff
          \melody
        }
        \lyricsto mel \new Lyrics { \stanzaI }
        \lyricsto mel \new Lyrics { \stanzaII }
        \lyricsto mel \new Lyrics { \stanzaIII }
        \lyricsto mel \new Lyrics { \stanzaIV }
      >>

      \new PianoStaff <<
        \set PianoStaff.midiInstrument = #"acoustic grand"
        \set PianoStaff.instrument = \markup { "Pianoforte." }

        \context Staff = upper \upper
        \context Staff = lower <<
          \clef bass
          \lower
        >>
      >>
    >>

    \layout { }

    \midi
    {
      \tempo 4 = 52
    }
  }
}
