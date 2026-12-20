\version "2.18.2"
\language "deutsch"
\include "Concerto_a_4_D.ly"

\paper {
  ragged-last-bottom = ##f
  ragged-right = ##f
}

\header {
  title = "Concerto à 4 Violini Concertati"
  subtitle = "Violin III"
  composer = "Georg Philipp Telemann"
  mutopiatitle = "Concerto in D major for four violins"
  mutopiacomposer = "TelemannGP"
  mutopiaopus = "TWV 40:202"
  mutopiainstrument = "Violin"
  source = "Manuscript"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  maintainer = "Urs Metzger"
  maintainerEmail = "urs@ursmetzger.de"

  publishDate = "2016-05-18"
  mutopiaId = "2118"
  copyright = \markup {\override #'(font-name . "DejaVu Sans, Bold") \override #'(baseline-skip . 0) \right-column {\with-url #"http://www.MutopiaProject.org" {\abs-fontsize #9  "Mutopia " \concat {\abs-fontsize #12 \with-color #white \char ##x01C0 \abs-fontsize #9 "Project "}}}\override #'(font-name . "DejaVu Sans, Bold") \override #'(baseline-skip . 0 ) \center-column {\abs-fontsize #11.9 \with-color #grey \bold {\char ##x01C0 \char ##x01C0 }}\override #'(font-name . "DejaVu Sans,sans-serif") \override #'(baseline-skip . 0) \column { \abs-fontsize #8 \concat {"Typeset using " \with-url #"http://www.lilypond.org" "LilyPond " \char ##x00A9 " 2016 " "by " \maintainer " " \char ##x2014 " " \concat { \publishDate "/" \mutopiaId }}\concat {\concat {\abs-fontsize #8 { \with-url #"http://creativecommons.org/licenses/by-sa/4.0/" "Creative Commons Attribution ShareAlike 4.0 International License "\char ##x2014 " free to distribute, modify, and perform" }}\abs-fontsize #13 \with-color #white \char ##x01C0 }}}
  tagline = ##f
}

\score {
  \header {
    opus = "TWV 40:202"
    piece = \markup { \bold \huge "Adagio" }
  }
  \adagioViolinIII
  \layout {
    indent = 6
  }
}

\score {
  \header {
    piece = \markup { \bold \huge "Allegro" }
  }
  \allegroViolinIII
  \layout {
    indent = 6
  }
}

\pageBreak

\score {
  \header {
    piece = \markup { \bold \huge "Grave" }
  }
  \graveViolinIII
  \layout {
    indent = 6
  }
}

\score {
  \header {
    piece = \markup { \bold \huge "Allegro" }
  }
  \allegroIIViolinIII
  \layout {
    indent = 6
  }
}
