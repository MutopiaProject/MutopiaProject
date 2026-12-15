\score {
  \new StaffGroupNoBar <<
    <<
      \context Voice = "vertumne" <<
        \set Voice . autoBeaming = ##f
        \characterName \markup Vertumne
        \global \clef "vhaute-contre" \includeNotes "vertumne"
      >>
      \new Lyrics \lyricsto "vertumne" { \includeLyrics "paroles-vertumne" }
      \new Lyrics \lyricsto "vertumne" { \includeLyrics "paroles-vertumne2" }
    >>
    <<
      \context Voice = "palaemon" <<
        \set Voice . autoBeaming = ##f
        \characterName \markup Palaemon
        \global \clef "vtaille" \includeNotes "palaemon"
      >>
      \new Lyrics \lyricsto "palaemon" { \includeLyrics "paroles-palaemon" }
      \new Lyrics \lyricsto "palaemon" { \includeLyrics "paroles-palaemon2" }
    >>
    \new Staff <<
      \global \clef "basse" \includeNotes "basse"
      \includeFigures "chiffres"
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 120 }
}
