\score {
  \new StaffGroupNoBar <<
    <<
      \context Voice = "silene" <<
        \set Voice . autoBeaming = ##f
        \characterName \markup Silene
        \global \clef "vtaille" \includeNotes "silene"
      >>
      \new Lyrics \lyricsto "silene" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "silene" { \includeLyrics "paroles2" }
    >>
    \new Staff << \global \clef "basse" \includeNotes "basse" >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 2 = 112 }
}
