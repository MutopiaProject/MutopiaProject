\version "2.10.14"

\header {
  title = "Adagio e Fuga in do minore"
  subtitle = "K. 546"
  composer = "Wolfgang Amadeus Mozart"

  mutopiatitle = "Adagio and Fugue in C minor"
  mutopiacomposer = "MozartWA"
  mutopiaopus = "KV 546"
  mutopiainstrument = "String Quartet"
  date = "1788/Jun/26"
  source = "Peters, 1???"
  style = "Classical"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "StembergerC"
  maintainerEmail = "carlo.stemberger@studenti.unimi.it"
  lastupdated = "2006-10-20"
  publishDate = "2007-02-01"
  mutopiaId = "852"
}

% General markings and annotations for each movement

mvmttext = {
  \once \override TextScript   #'padding = #'2.5
  \once \override TextScript   #'extra-offset = #'(-3.5 . 0)
  \once \override TextScript   #'font-size = #1
  \once \override TextScript   #'font-series = #'bold
  \override Score.MetronomeMark   #'transparent = ##t
}

mI = \context Voice {
  \time 3/4
  \mvmttext
  s4^\markup { "Adagio" }
  s2 | s2.*11 |
  \mark \default s2.*11 |%		A
  \mark \default s2.*11 |%		B
  \mark \default s2.*18 |%		C
  \bar "||"
}

mII = \context Voice {
  \time 4/4
  \mvmttext
  s1*9^\markup { "Allegro" } |
  s1*4 |
  \mark #4 s1*16 |%		D
  \mark \default s1*15 |%		E
  \mark \default s1*15 |%		F
  \mark \default s1*13 |%		G
  \mark \default s1*18 |%		H
  \mark \default s1*12 |%		J
  \mark \default s1*17 |%		K
  \bar "|."
}
