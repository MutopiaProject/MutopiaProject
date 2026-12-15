\score {
  \new StaffGroupNoBar <<
    \newStaff << \scoreInit \global \dessus \includeNotes "dessus-1" >>
    \newStaff << \global \dessus \includeNotes "dessus-2" >>
    <<
      \context Voice = "basse" <<
        \set Voice . autoBeaming = ##f
        \global
        \basse \includeNotes "voix-basse"
      >>
      \new Lyrics \lyricsto "basse" { \includeLyrics "paroles" }
      \new Lyrics \lyricsto "basse" { \includeLyrics "paroles2" }
    >>
    \newStaff << \global \basse \includeNotes "basse" >>
  >>
  \layout { #(define tweak-key (*current-piece*)) }

  \midi {
    \tempo 2 = 80
  }


}
