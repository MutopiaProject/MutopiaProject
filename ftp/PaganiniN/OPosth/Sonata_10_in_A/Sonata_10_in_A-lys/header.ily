\version "2.18.0"

\header {
  title = "Sonata No. 10 in A"
  composer = "Nicolò Paganini"
  opus = "Op. Posth."
  style = "Romantic"
  license = "CC0-1.0"
  source = "B. Schott's Söhne, n. d. (ca. 1850). Plate 17530 (IMSLP #92136)"
  maintainer = "Felix Janda"
  maintainerEmail = "felix.janda (at) posteo.de"
  mutopiacomposer = "PaganiniN"
  mutopiainstrument = "Violin, Cello"

  publishDate = "2014-04-21"
  mutopiaId = "1950"
  copyright =  \markup { \override #'(baseline-skip . 0 ) \right-column { \sans \bold \with-url #"http://www.MutopiaProject.org" { \abs-fontsize #9  "Mutopia " \concat { \abs-fontsize #12 \with-color #white \char ##x01C0 \abs-fontsize #9 "Project " } } } \override #'(baseline-skip . 0 ) \center-column { \abs-fontsize #12 \with-color #grey \bold { \char ##x01C0 \char ##x01C0 } } \override #'(baseline-skip . 0 ) \column { \abs-fontsize #8 \sans \concat { " Typeset using " \with-url #"http://www.lilypond.org" "LilyPond" " by " \maintainer " " \char ##x2014 " " \concat { \publishDate "/" \mutopiaId } } \concat { \concat { \abs-fontsize #8 \sans{ " Placed in the " \with-url #"http://creativecommons.org/licenses/publicdomain" "public domain" " by the typesetter " \char ##x2014 " free to distribute, modify, and perform" } } \abs-fontsize #13 \with-color #white \char ##x01C0 } } }
  tagline = ##f
}
