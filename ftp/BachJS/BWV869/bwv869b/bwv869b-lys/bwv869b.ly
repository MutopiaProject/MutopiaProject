\version "2.18.2"
\include "notes.ily"

#(set-global-staff-size 16)

\header {
  title = "Fuga XXIV"
  opus = "BWV 869"
  composer = "Johann Sebastian Bach (1685-1750)"

  mutopiatitle = "Das Wohltemperierte Clavier I, Fuga XXIV"
  mutopiacomposer = "BachJS"
  mutopiainstrument = "Harpsichord, Piano"
  source = "Breitkopf & Härtel, 1866"

  style= "Baroque"
  license = "CC0-1.0"
  mutopiamaintainer = "PerlI"
  maintainerEmail = "itay.perl[at ]gmail.com"

  publishDate = "2015-09-01"
  mutopiaId = "1563"
}

\score {
  \new PianoStaff <<
    \accidentalStyle piano
    \set PianoStaff.connectArpeggios = ##t
    \new Staff = "RH" { << \soprano \\ \alto >> }
    \new Staff = "LH" { << \tenore \\ \basso >> }
  >>
  \midi {
    % see http://lsr.dsi.unimi.it/LSR/Item?id=438
    \context {
      \Staff
      \remove "Staff_performer"
    }
    \context {
      \Voice
      \consists "Staff_performer"
    }
  }
  \layout{}
}
