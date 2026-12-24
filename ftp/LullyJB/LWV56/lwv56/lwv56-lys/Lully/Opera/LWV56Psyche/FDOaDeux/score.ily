\score {
  \new StaffGroupNoBar <<
    <<
      \context Voice = "dessus" <<
        \set Voice . autoBeaming = ##f
        \global \clef "vdessus" \includeNotes "voix-dessus"
      >>
      \new Lyrics \lyricsto "dessus" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "dessus" { \includeLyrics "paroles2" }
    >>
    <<
      \context Voice = "bas-dessus" <<
        \set Voice . autoBeaming = ##f
        \global \clef "vbas-dessus" \includeNotes "voix-bas-dessus"
      >>
      \new Lyrics \lyricsto "bas-dessus" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "bas-dessus" { \includeLyrics "paroles2" }
    >>
    \new Staff << \global \clef "basse" \includeNotes "basse" >>
  >>
  \layout { }
  \midi { \tempo 4 = 120 }
}
