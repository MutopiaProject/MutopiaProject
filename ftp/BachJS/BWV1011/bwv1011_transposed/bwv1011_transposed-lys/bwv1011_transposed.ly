\version "2.18.2"
% Note - Character set converted to UTF-8 for source repository consistency
% For correct compilation with LilyPond 2.4 this change may need to be reverted

\header {
  title = "Suite 5 for Cello Solo"
  opus = "BWV 1011"
  composer = "Johann Sebastian Bach"
  enteredby = "Sébastien Manen"

  mutopiatitle = "Suite 5 for Cello Solo"
  mutopiacomposer = "BachJS"
  mutopiaopus = "BWV1011"
  mutopiainstrument = "Cello"
  source = "Werner Icking"
  style = "Baroque"
  maintainer = "Sébastien Manen"
  maintainerEmail = "sebastien(dot)bugzilla(at)gmail(dot)com"
  lastupdated = "2017-11-28"
  moreinfo = "An edition for viola is also available in the zipped sources. See also <a href=\"http://www.mutopiaproject.org/cgibin/piece-info.cgi?id=2219\">Piece 2219</a>"
  license = "CC0-1.0"
  publishDate = "2018-03-31"
  mutopiaId = "2215"
}

\include "./bwv-1011-1_transposed.ly"
\include "./bwv-1011-2_transposed.ly"
\include "./bwv-1011-3_transposed.ly"
\include "./bwv-1011-4_transposed.ly"
\include "./bwv-1011-5-1_transposed.ly"
\include "./bwv-1011-5-2_transposed.ly"
\include "./bwv-1011-6_transposed.ly"


\paper {
  ragged-last-bottom = ##f
  %ragged-bottom = ##t
}

\book {

  \score {
    { \clef "bass" \transpose c c { \prelude } }
    \layout { system-count = 39 }
    \header { piece = "Präludium" }
    \midi { \tempo 2 = 60}
  }
  \pageBreak

  \score {
    { \clef "bass" \transpose c c { \allemande } }
    \layout { %{ Use LilyPond defaults %} }
    \header { piece = "Allemande" }
    \midi {\tempo 4 = 90 }
  }
  \pageBreak

  \score {
    { \clef "bass" \transpose c c { \courante } }
    \layout { system-count = 8 }
    \header { piece = "Courante" }
    \midi {\tempo 4 = 96 }
  }

  \score {
    { \clef "bass" \transpose c c { \sarabande } }
    \layout { %{ Use LilyPond defaults %} }
    \header { piece = "Sarabande" }
    \midi {\tempo 4 = 50}
  }
  \pageBreak

  \score {
    { \clef "bass" \transpose c c { \gavotteI } }
    \layout { system-count = 8 }
    \header { piece = "Gavotte 1" }
    \midi {\tempo 4 = 130 }
  }

  \score {
    { \clef "bass" \transpose c c { \gavotteII } }
    \layout { %{ Use LilyPond defaults %} }
    \header { piece = "Gavotte 2" }
    \midi {\tempo 2 = 65}
  }
  %%\pageBreak

  \score {
    { \clef "bass" \transpose c c { \gigue } }
    \layout { %{ Use LilyPond defaults %} }
    \header { piece = "Gigue" }
    \midi {\tempo 4. = 80}
  }

}
