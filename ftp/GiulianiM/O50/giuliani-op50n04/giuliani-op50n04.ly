\version "2.10.33"

\header {
  title             = "Opus 50 No. 4"
  composer          = "Mauro Giuliani"
  meter             = "Grazioso"
  opus              = "Op. 50"
  piece             = "No. 4"
  mutopiacomposer   = "GiulianiM"
  mutopiainstrument = "Guitar"
  source            = "Statens musikbibliotek - The Music Library of Sweden"
  style             = "Classical"
  license           = "CC-BY-4.0"
  maintainer        = "Stephen Rhen"
  maintainerEmail   = "srhen@verizon.net"
  publishDate = "2008-03-05"
  mutopiaId = "1332"
}

saprano = \relative c'' {
  \stemUp
  \partial 8*1 d8
  d4. b
  g4. r4 d'8
  d4. c
  a4. r
  %5
  d4. e
  d4. r8 c b
  a4. b
  a4. r
  d4. b
  %10
  g4. r4 d'8
  d4. c
  a4. r
  d4. e
  d4. r8 c a
  %15
  r8 b g r4.
  g4. a
  b4. d
  g,4. a
  b4. d
  %20
  b4. d
  b4. d
  <g, b g'>4. r
}

bass = \relative c' {
  \stemDown
  \partial 8*1 r8
  g8 b d g, b d
  g,8 b d g, b d
  fis,8 a d fis, a d
  fis,8 a d fis, a d
  %5
  b8 d g c, e g
  b,8 d g g,4 r8
  fis8 a d g, b d
  fis,8 a d c b a
  g8 b d g, b d
  %10
  g,8 b d g, b d
  fis,8 a d fis, a d
  fis,8 a d fis, a d
  b8 d g c, e g
  b,8 d g c,4.
  %15
  d4. d8 e fis
  g,8 b d fis, a d
  g,8 b d fis, a d
  g,8 b d fis, a d
  g,8 b d fis, a d
  %20
  g,8 b d fis, a d
  g,8 b d fis, a d
  g,4. r
}

\score {
  {
    \key g \major
    \time 6/8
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
      tempoWholesPerMinute = #(ly:make-moment 108 4)
    }
  }
}
