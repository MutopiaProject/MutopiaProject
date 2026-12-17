\version "2.18.2"
\header {
  title = "String Quartet in E-flat major"
  subtitle = "Op. 76 No. 6"
  composer = "Franz Joseph Haydn (1732-1809)"

  mutopiatitle = "String Quartet in E-flat major"
  mutopiacomposer = "HaydnFJ"
  mutopiaopus = "Op. 76 No. 6"
  mutopiainstrument = "String Quartet"
  date = "1796-1797"
  source = "Kalmus"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Maurizio Tomasi"
  maintainerEmail = "zio_tom78@hotmail.com"

  publishDate = "2015-10-16"
  mutopiaId = "388"
}

% General markings and annotations for each movement

headerI = "Allegretto."
headerII = "Fantasia. Adagio"
headerIII = "Menuetto. Presto."
headerIV = "Finale. Allegro spiritoso."

timeI = { \time 2/4 \partial 16 }
timeII = \time 3/4
timeIII = { \time 3/4 \partial 4 }
timeIV = { \time 3/4 \partial 8*3 }

markingsI =  {
  s16
  s2*144

  \tempo "Allegro."
}

markingsIII =  {
  s4
  s2.*59

  s2
  \mark \markup {\bold "Alternativo."}
  s4

  s2.*95

  s2
  \override Score.RehearsalMark.break-visibility = #begin-of-line-invisible
  \override Score.RehearsalMark.self-alignment-X = #1
  \mark \markup { \large { \italic "Menuetto D.C." } }
}
