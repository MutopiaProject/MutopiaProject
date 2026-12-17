\version "2.18.2"

\language "deutsch"

\include "stile.ily"
\include "defn.ily"

exercise = "10"
tonality_deutsch = "E moll"
tonality_fr =  \markup { "Mi mineur." }
meter = { \tempo 4 = 121 }


\header {
  composer            =       \markup { \bold "Carl Czerny" " (* 21. Februar 1791; † 15. Juli 1857)" }
  mutopiacomposer     =       "CzernyC"

  title               =       "50 Melodische Übungsstücke"
  mutopiatitle        =       "50 Melodische Übungsstücke, No. 10"

  opus                =       "Op. 840"
  piece               =       \markup { "Etüde" \number \tiny "10" }
  mutopiaopus         =       "Op. 840, No. 10"

  source              =       "IMSLP; Mainz: Schott, n.d.[1855]. Plate 13253"
  style               =       "Romantic"
  moreInfo	      =       "Exercices Progressifs dans tous les tons majeurs et mineurs; Melodic studies"
  license             =       "CC0-1.0"
  enteredby           =       "Manuela" %Manuela Gößnitzer
  maintainer          =       "Manuela"
  maintainerEmail     =       "pressephotografin--gmail.com"
  maintainerWeb       =       "https://github.com/CarlCzerny/Op-840"
  mutopiainstrument   =       "Piano"

  publishDate = "2017-04-10"
  mutopiaId = "2177"
}

\paper {
  ragged-last-bottom = ##t
  ragged-right = ##f
}

\include "etude-10.ily"

\include "score-layout.ily"
\include "score-midi.ily"
