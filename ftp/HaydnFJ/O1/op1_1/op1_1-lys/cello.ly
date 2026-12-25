\version "2.18.2"
\language "deutsch"

\paper {
  ragged-bottom = ##t
  ragged-last-bottom = ##t
}

\header {
  title = "String Quartet in B-flat major"
  subtitle = \markup { \abs-fontsize #14 "Violoncello" }
  composer = "Joseph Haydn (1732-1809)"
  opus = "Op. 1 No. 1"

  mutopiacomposer = "HaydnFJ"
  mutopiainstrument = "String Quartet"
  date = "ca. 1757-62"
  source = "Trautwein & Comp, Berlin"
  style = "Classical"
  license = "CC-BY-4.0"
  mutopiamaintainer = "MetzgerU"

  publishDate = "2018-02-08"
  mutopiaId = "2213"
}

\include "defs.ily"
\include "vc_a.ily"
\include "vc_b.ily"
\include "vc_c.ily"
\include "vc_d.ily"
\include "vc_e.ily"

\score {
  \Cello_a
  \header {
    piece = \markup { \hspace #53.2 \abs-fontsize #16 \bold \raise #3 { "I." }}
  }
  \layout { indent = 10 \mm }
}

\pageBreak

\score {
  \Cello_b
  \header {
    opus = " "
    piece = \markup { \hspace #44 \abs-fontsize #16 \bold \raise #3 { "II. Menuetto" }}
  }
  \layout { indent = 10 \mm }
}

\pageBreak

\score {
  \Cello_c
  \header {
    opus = " "
    piece = \markup { \hspace #52 \abs-fontsize #16 \bold \raise #2 { "III." }}
  }
  \layout { indent = 10 \mm }
}

\score {
  \Cello_d
  \header {
    opus = " "
    piece = \markup { \hspace #44 \abs-fontsize #16 \bold \raise #3 { "IV. Menuetto" }}
  }
  \layout { indent = 10 \mm }
}

\pageBreak

\score {
  \Cello_e
  \header {
    opus = " "
    piece = \markup { \hspace #53 \abs-fontsize #16 \bold \raise #3 { "V." }}
  }
  \layout { indent = 10 \mm }
}
