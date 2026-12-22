\version "2.18.2"

\header {
  % For formatting purposes no 'title' nor 'opus'
  composer = \markup \larger "Johann Sebastian Bach, BWV 895"
  enteredby = "Andreas Scherer"

  mutopiatitle = "Preludio con Fuga"
  mutopiacomposer = "BachJS"
  mutopiaopus = "BWV 895"
  mutopiainstrument = "Harpsichord, Piano"
  source = "Naumann; Breitkopf und Härtel, 1890"
  style = "Baroque"
  license = "CC0-1.0"
  maintainer = "Andreas Scherer"
  maintainerEmail = "andreas_mutopia@freenet.de"
  lastupdated = "2016-10-22"    % - Javier Ruiz-Alma

  publishDate = "2016-11-01"
  mutopiaId = "492"
}

\include "preludio.ly"
\include "fuga.ly"

\paper {
  top-margin = 8\mm
  line-width = 18.6\cm
  top-system-spacing.basic-distance = #8
}

% Preludio
\score {
  \new PianoStaff <<
    \context Staff = prelUpper <<
      \prelGlobal \prelI \\ \prelII
    >>
    \context Staff = prelLower <<
      \prelGlobal \clef "bass" \prelIII \\ \prelIV
    >>
  >>

  \midi {
    \tempo 4 = 54
  }

  \layout { %{ Use LilyPond defaults %} }
  \header { piece = "Preludio" }
}

% Fuga
\score {
  \new PianoStaff <<
    \context Staff = "fugaUpper" <<
      \fugaGlobal \fugaI \\ \fugaII
    >>
    \context Staff = "fugaLower" <<
      \fugaGlobal \clef "bass" \fugaIII \\ \fugaIV \\ \fugaV
    >>
  >>

  \midi {
    \tempo 4 = 72
  }
  \layout { %{ Use LilyPond defaults %} }
  \header { piece = "Fuga a 4 voci" }
}
