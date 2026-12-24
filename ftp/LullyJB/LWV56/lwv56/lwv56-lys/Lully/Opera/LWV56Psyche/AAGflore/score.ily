\score {
  \new StaffGroupNoBar <<
    <<
      \context Voice = "flore" <<
        \set Voice . autoBeaming = ##f
        \characterName \markup Flore
        \global \clef "vbas-dessus" \includeNotes "flore"
      >>
      \new Lyrics \lyricsto "flore" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "flore" { \includeLyrics "paroles2" }
    >>
    \new Staff <<
      \global \clef "basse" \includeNotes "basse"
      \includeFigures "chiffres"
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 144 }
}
