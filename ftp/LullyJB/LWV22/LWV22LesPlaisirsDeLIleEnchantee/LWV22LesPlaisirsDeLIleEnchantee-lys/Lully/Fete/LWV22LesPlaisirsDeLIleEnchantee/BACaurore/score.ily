\score {
  \new StaffGroupNoBar <<
    \new Staff <<
      \new Voice = "aurore" \with { autoBeaming = ##f } <<
        \global
        \clef "vbas-dessus" \includeNotes "aurore"
      >>
      \new Lyrics \lyricsto "aurore" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "aurore" { \includeLyrics "paroles2" }
    >>
    \new Staff <<
      \global
      \clef "basse" \includeNotes "basse"
      \includeFigures "chiffres"
    >>
  >>
  \layout { }
  \midi { \tempo 4 = 208 }
}
