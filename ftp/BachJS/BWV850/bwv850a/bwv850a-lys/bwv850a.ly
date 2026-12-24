\version "2.11.52"
\include "notes.ily"

#(set-global-staff-size 17)

\header {
  title = "Praeludium V"
  opus = "BWV 850"
  composer = "Johann Sebastian Bach (1685-1750)"

  mutopiatitle = "Das Wohltemperierte Clavier I, Praeludium V"
  mutopiacomposer = "BachJS"
  mutopiainstrument = "Harpsichord, Piano"
  source = "Breitkopf & Härtel, 1866"

  style= "Baroque"
  license = "CC0-1.0"
  mutopiamaintainer = "PerlI"
  publishDate = "2008-07-30"
  mutopiaId = "1496"
}

\score {
  \new PianoStaff <<
    #(set-accidental-style 'piano)
    \set PianoStaff.connectArpeggios = ##t
    \new Staff = "RH" \rightHand
    \new Staff = "LH" \leftHand
  >>
  \midi{}
  \layout{}
}
