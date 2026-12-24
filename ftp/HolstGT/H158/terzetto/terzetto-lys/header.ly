\version "2.18.2"
\language "deutsch"

scaleNote = \markup\concat{
  (
  \smaller\general-align #Y #DOWN \note #"4" #1
  " = "
  \smaller\general-align #Y #DOWN \note #"4." #1
  )
}

\include "flute.ly"
\include "oboe.ly"
\include "viola.ly"

\header {
  title = "Terzetto"
  subtitle = "in Two Movements"
  instrument = "for Flute, Oboe and Viola"
  composer = "Gustav Holst"
  opus = "H158"
  mutopiacomposer = "HolstGT"
  mutopiainstrument = "Flute, Oboe, Viola"
  %source = "IMSLP #21576"%}
  source = "London: J. & W. Chester, 1944. Plate J.W.C. 258."
  style = "Classical"
  license = "CC-BY-4.0"
  mutopiamaintainer = "ClauseckerR"
  maintainerEmail = "fuzxxl@gmail.com"
  maintainerWeb = "http://fuz.su"
  publishDate = "2017-11-16"
  mutopiaId = "2208"
}
