\version "2.10.33"

\header {
  title             = "Opus 50 No. 8"
  composer          = "Mauro Giuliani"
  meter             = "Allegretto"
  opus              = "Op. 50"
  piece             = "No. 8"
  mutopiacomposer   = "GiulianiM"
  mutopiainstrument = "Guitar"
  source            = "Statens musikbibliotek - The Music Library of Sweden"
  style             = "Classical"
  license           = "CC-BY-4.0"
  maintainer        = "Stephen Rhen"
  maintainerEmail   = "srhen@verizon.net"
  publishDate = "2008-03-05"
  mutopiaId = "1336"
}


saprano = \relative c'' {
  \stemUp
  \partial 8*1 b8
  c4 a8 r4 a8
  b4 g8 r4 b8
  a4 d8 d4 d8
  b4. r4 b8
  %5
  c4 a8 r4 a8
  b4 g8 r4 b8
  a4 d8 d4 d8
  g,4. r4 g'8
  e4 c8 r4 e8
  %10
  d4. b4 g'8
  e4 c8 g'4 e8
  d4. r4 b8
  c4 a8 r4 a8
  b4 g8 r4 b8
  %15
  a4 d8 d4 d8
  b4. r4 b8
  c4 a8 r4 a8
  b4 g8 r4 b8
  a4 d8 d4 d8
  %20
  <g, b>4. <a c>
  <g b>4. <a c>
  <g b>4. r
}

bass = \relative g {
  \partial 8*1 r8
  fis8 a d fis, a d
  g,8 b d g, b d
  fis,8 a d fis, a d
  g,8 b d g, b d
  %5
  fis,8 a d fis, a d
  g,8 b d g, b d
  fis,8 a d fis, a d
  g,8 b d g, b d
  c8 e g c, e g
  %10
  b,8 d g b, d g
  c,8 e g c, e g
  b,8 d g g, b d
  fis,8 a d fis, a d
  g,8 b d g, b d
  %15
  fis,8 a d fis, a d
  g,8 b d g, b d
  fis,8 a d fis, a d
  g,8 b d g, b d
  fis,8 a d fis, a d
  %20
  g,8 b d fis, a d
  g,8 b d fis, a d
  <g, b d>4. r
}


\score {
  {
    \key g \major
    \time 6/8
    << \saprano \\ \bass >>
  }
  \layout {
    \context {
      \Score
      fingeringOrientations = #'(left)
    }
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
