\version "2.19.32"

\header {
  title = "24 Studies for the Guitar"
  mutopiatitle = "24 Studies for the Guitar, No. 6"
  source = "Vienna: Ant. Diabelli et comp. Plate No. 4050"
  %source = "Statens musikbibliotek - The Music Library of Sweden"
  date = "c.1832"
  composer = "Mauro Giuliani"
  opus = "Op. 100"
  piece = "No. 6"
  mutopiacomposer = "GiulianiM"
  mutopiainstrument = "Guitar"
  style = "Classical"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "LarsenG"
  maintainerEmail = "glenl.glx at gmail.com"

  publishDate = "2015-12-23"
  mutopiaId = "1801"
}

\paper {
  % add space between composer/opus markup and first staff
  markup-system-spacing #'padding = #3
  % add a little space between composer and opus
  markup-markup-spacing #'padding = #1.2
  top-margin = #8
  bottom-margin = #10
}

\layout {
  indent = 60\pt
  short-indent = 0\pt
}

upperVoice = \relative c' {
  \voiceOne
  r16^\markup{"I"} a[ c f] f[ d a f] |
  r16 a[ c f] f[ d a f] |
  \repeat unfold 2 { r16 bes[ d f] f[ d bes f] | }
  \repeat unfold 2 { r16 a[ c f] f[ c a f] | }
  r16 bes[ des g] g[ des bes e,] |
  r16 bes'[ c g'] g[ c, bes e,] |
  r16 a[ c f] f[ c a f] |
  r16 bes[ d g] g[ d bes bes,] |
  r16 a'[ c f] f[ c a c,] |
  r16 bes'[ c e] e[ c bes c,] |
  r16 a'[ c f] f[ c a f] |
  r16 a[ cis g'] g[ cis, a e] |
  \repeat unfold 2 { r16 a[ d f] f[ d a d,] | }
  \repeat unfold 2 { r16 a'[ cis e] e[ cis a a,] | }
  \repeat unfold 2 { r16 a'[ cis f] f[ cis a a,] | }
  \repeat unfold 2 { r16 a'[ d f] f[ d a d,] | }
  \repeat unfold 2 { r16 a'[ d f] f[ d a g,] | }
  \repeat unfold 2 { r16 bes'[ d e] e[ d bes g,] | }
  r16 a'[ d f] f[ d a a,] |
  r16 a'[ cis e] e[ cis a a,] |
  \repeat unfold 2 { r16 a'[ d f] f[ d a f] | }
  <a d f>2
  \bar "||"
}

lowerVoice = \relative c {
  \voiceTwo
  \repeat unfold 6 { f2 | }
  \repeat unfold 2 { e2 | }
  f2 |
  bes,2 |
  c2 |
  c2 |
  f2 |
  f2 |
  \repeat unfold 2 { d2 | }
  \repeat unfold 4 { a2 | }
  \repeat unfold 2 { d2 | }
  \repeat unfold 4 { g,2 | }
  \repeat unfold 2 { a2 | }
  \repeat unfold 3 { d2 | }
}

\score {
  <<
    \new Staff = "Guitar"
    <<
      \set Staff.instrumentName = #"Allegro."
      \set Staff.midiInstrument = #"acoustic guitar (nylon)"
      \clef "treble_8"
      \key f \major
      \time 2/4
      \context Voice = "upperVoice" \upperVoice
      \context Voice = "lowerVoice" \lowerVoice
    >>
    %{
    \new TabStaff = "guitar tab"
    <<
      \clef moderntab
      \context TabVoice = "upperVoice" \upperVoice
      \context TabVoice = "lowerVoice" \lowerVoice
    >>
    %}
  >>
  \layout {}
  \midi {
    \tempo 4 = 96
  }
}
