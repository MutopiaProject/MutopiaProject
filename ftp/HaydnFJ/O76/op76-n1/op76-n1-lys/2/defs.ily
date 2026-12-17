\version "2.18.2"
\header {
  title = "String Quartet in D minor (“Fifths”)"
  subtitle = "Op. 76 No. 2"
  composer = "Franz Joseph Haydn (1732-1809)"

  mutopiatitle = "String Quartet in D minor"
  mutopiacomposer = "HaydnFJ"
  mutopiaopus = "Op. 76 No. 2"
  mutopiainstrument = "String Quartet"
  date = "1796-1797"
  source = "Kalmus"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Maurizio Tomasi"
  maintainerEmail = "zio_tom78@hotmail.com"

  publishDate = "2015-10-16"
  mutopiaId = "384"
}

% General markings and annotations for each movement

headerI = "Allegro"
headerII = "Andante o più tosto allegretto"
headerIII = "Menuetto. Allegro ma non troppo"
headerIV = "Finale. Vivace assai"

timeI = \time 4/4
timeII = { \time 6/8 \partial 8 }
timeIII = { \time 3/4 \partial 4 }
timeIV = { \time 2/4 \partial 8 }

markingsII =  {
  s8
  s2.*56

  s4^\markup { \large "più adagio e più piano" }
}

markingsIII =  {
  s4
  s2.*37

  s2
  \mark \markup { \bold "Trio." }
  s4

  s2.*42 s2
  \override Score.RehearsalMark.break-visibility = #begin-of-line-invisible
  \override Score.RehearsalMark.self-alignment-X = #1
  \mark \markup { \large { \italic "Menuetto D.C." } }
}
