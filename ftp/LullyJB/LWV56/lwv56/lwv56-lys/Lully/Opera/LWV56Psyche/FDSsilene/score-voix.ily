\score {
  \new Staff <<
    \context Voice = "silene" \with { autoBeaming = ##f } <<
      \characterName \markup Silene
      \global \clef "vtaille" \includeNotes "silene"
    >>
    \new Lyrics \lyricsto "silene" { \includeLyrics "paroles1" }
    \new Lyrics \lyricsto "silene" { \includeLyrics "paroles2" }
  >>
  \layout { indent = \largeindent }
}
