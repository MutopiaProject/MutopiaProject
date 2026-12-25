\version "2.10.25"

\header {
  title = "Nearer My God to Thee"
  composer = "Lowell Mason (1792-1872)"
  mutopiacomposer = "MasonL"
  mutopiainstrument = "Voice (SATB)"
  date = "1856"
  source = "Cleveland: S. Brainard's Sons, 1883. Plate 15707-5"
  style = "Hymn"
  enteredby = "Ross Uber"
  mutopiamaintainer = "UberR"
  maintainerEmail = "ross@uber.name"
  license = "CC0-1.0"
  publishDate = "2007-09-11"
  mutopiaId = "1034"
}

global= {
  \time 4/4
  \key g \major
}

Soprano = \new Voice {
  \relative c''{
    \set Staff.instrumentName = "Soprano "

    b2 a4. g8 g4. e8 e2 d g4 b a2. r4 b2 a4. g8 g4. e8 e2 d4 g fis a g2. r4 d'2 e4. d8 d4 b d2 d e4. d8 d4 b a2 b a4. g8 g4. e8 e2 d4 g fis a g1

    \bar "|."
  }
}

Alto = \new Voice {
  \relative c'{
    \set Staff.instrumentName = "Alto "

    <b d g>2 <c d fis>4. <b e>8 <g c e>4. <g c>8 <g c>2 <g b>2 <g d'>4 <d' g> <d fis>2. r4 <b d g>2 <c d fis>4. <b e>8 <g c e>4. <g c>8 <g c>2 <g b>4 <b d> <a d> <c d> <b d>2. r4 <d g>2 <e g>4. <d g>8 <d g>4 <b g'> <d g>2 <d g b> <e g c>4. <d g b>8 <d a>4 <d g> <d fis>2 <b d g> <c d fis>4. <b e>8 <g c e>4. <g c>8 <g c>2 <g b>4 <b d> <a d> <c d fis> <b d>1

    \bar "|."
  }
}

Tenor = \new Voice {
  \relative c{
    \set Staff.instrumentName = "Tenor "
    \clef bass

    <d g>2 d4. e8 c4. c8 c2 g b4 g d'2. r4 <d g>2 d4. e8 c4. c8 c2 d4 d d d <d g>2. r4 b'2 c4. b8 b4 g b2 g g4. g8 fis4 g d8 c a d <d g>2 d4. e8 c4. c8 c2 d4 d d d <d g>1

    \bar "|."
  }
}

Bass = \new Voice {
  \relative c{
    \set Staff.instrumentName = "Bass "
    \clef bass

    g2 d4. e8 c4. c8 c2 g b4 g d'2. r4 g2 d4. e8 c4. c8 c2 d4 d d d g2. r4 g'2 g4. g8 g4 g g2 g, c4. g8 fis4 g d'8 c a d g,2 d4. e8 c4. c8 c2 d4 d d d g1

    \bar "|."
  }
}

\score {
  \new StaffGroup <<
    \new Staff << \global \Soprano >>
    \new Staff << \global \Alto >>
    \new Staff << \global \Tenor >>
    \new Staff << \global \Bass >>
  >>
  \layout {
    \context {
      \Score
      \override SpacingSpanner #'spacing-increment = #3
    }
  }
  \midi { }
}
