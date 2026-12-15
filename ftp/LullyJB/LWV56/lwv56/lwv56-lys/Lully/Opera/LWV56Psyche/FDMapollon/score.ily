\score {
  \new StaffGroupNoBar <<
    <<
      \context Voice = "apollon" <<
        \set Voice . autoBeaming = ##f
        \characterName \markup Apollon
        \global \clef "vhaute-contre" \includeNotes "apollon"
      >>
      \new Lyrics \lyricsto "apollon" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "apollon" { \includeLyrics "paroles2" }
    >>
    \new Staff << \global \clef "basse" \includeNotes "basse" >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 2 = 92 }
}
