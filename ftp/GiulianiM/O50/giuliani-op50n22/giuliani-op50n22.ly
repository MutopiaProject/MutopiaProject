\version "2.10.33"

\header {
  title             = "Opus 50 No. 22"
  composer          = "Mauro Giuliani"
  meter             = "Allegretto"
  opus              = "Op. 50"
  piece             = "No. 22"
  mutopiacomposer   = "GiulianiM"
  mutopiainstrument = "Guitar"
  source            = "Statens musikbibliotek - The Music Library of Sweden"
  style             = "Classical"
  license           = "CC-BY-4.0"
  maintainer        = "Stephen Rhen"
  maintainerEmail   = "srhen@verizon.net"
  publishDate = "2008-03-05"
  mutopiaId = "1350"
}

saprano = \relative d'' {
  \stemUp
  \slurDown
  \partial 4*1 d8 e
  fis16( g) e( fis) d fis e d
  cis16( d) b cis a( gis) a b
  cis16( d) e fis g( e) a g
  fis16( g) e( fis) d a d e
  %5
  fis16( g) e fis d fis e d
  cis16( d) b cis a( gis) a b
  cis16 d e fis g e a cis,
  r16 d a fis d8 a''
  g16( a) e a g( a) e a
  %10
  fis16( g) a fis d a d fis
  a16( g) dis e g( fis) cis d
  e16 cis d b a cis e a
  gis16( a) e a g( a) e a
  fis16 g a fis d fis e d
  %15
  e16 a e cis e d b gis
  r16 a gis a b cis d e
  fis16( g) e fis d fis e d
  cis16 d b cis a gis a b
  cis16( d) e fis g( e) a g
  %20
  fis16( g) e fis d a d e
  fis16( g) e fis d fis e d
  r16 b( cis) d e( fis) g e
  r16 fis, a d r e, a cis
  <d fis>4 r
}

bass = \relative d' {
  \stemDown
  \partial 4*1 r4
  d4 d
  a4 a
  a4 a
  d4 d
  %5
  d4 d
  a4 a
  a4 a
  d4 d8 r
  a4 a
  %10
  d4 d
  a4 d
  a4 r
  a4 a
  d4 d
  %15
  a4 e
  a4 r
  d4 d
  a4 a
  a4 a
  %20
  d4 d
  d4 d
  g,4 r
  a4 a
  <d a'>4 r
}

\score {
  {
    \key d \major
    \time 2/4
    << \saprano \\ \bass >>
  }
  \layout {
    \context {
      \Staff
      midiInstrument = "acoustic guitar (nylon)"
      \override NoteCollision #'merge-differently-headed = ##t
      \override NoteCollision #'merge-differently-dotted = ##t
    }
  }
  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 132 4)
    }
  }
}
