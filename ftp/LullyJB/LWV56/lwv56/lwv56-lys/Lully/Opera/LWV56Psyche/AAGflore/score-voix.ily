\score {
  \new Staff <<
    \context Voice = "flore" \with { autoBeaming = ##f } <<
      \characterName \markup Flore
      \global \clef "vbas-dessus" \includeNotes "flore"
    >>
    \new Lyrics \lyricsto "flore" { \includeLyrics "paroles1" }
    \new Lyrics \lyricsto "flore" { \includeLyrics "paroles2" }
  >>
  \layout { indent = \largeindent }
}
