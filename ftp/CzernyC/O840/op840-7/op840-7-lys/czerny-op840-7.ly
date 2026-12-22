\version "2.18.2"

\language "deutsch"

\include "stile.ily"
\include "defn.ily"

exercise = "7"
tonality_deutsch = "G dur"
tonality_fr = "Sol majeur."
meter = { \tempo 4 = 140 }

\paper { page-count = 2 }

\header {
  composer            =       \markup { \bold "Carl Czerny" " (* 21. Februar 1791; † 15. Juli 1857)" }
  mutopiacomposer     =       "CzernyC"

  title               =       "50 Melodische Übungsstücke"
  mutopiatitle        =       "50 Melodische Übungsstücke, No. 7"

  opus                =       "Op. 840"
  piece               =       \markup { "Etüde" \number \tiny "7" }
  mutopiaopus         =       "Op. 840, No. 7"

  source              =       "IMSLP; Mainz: Schott, n.d.[1855]. Plate 13253"
  style               =       "Romantic"
  moreInfo	      =       "Exercices Progressifs dans tous les tons majeurs et mineurs; Melodic studies"
  license             =       "CC0-1.0"
  enteredby           =       "Manuela" %Manuela Gößnitzer
  maintainer          =       "Manuela"
  maintainerEmail     =       "pressephotografin--gmail.com"
  maintainerWeb       =       "https://github.com/CarlCzerny/Op-840"
  mutopiainstrument   =       "Piano"

  publishDate = "2016-11-21"
  mutopiaId = "2152"
}

\include "etude-07.ily"

\include "score-layout.ily"
\include "score-midi.ily"
