
\score {
  \new StaffGroupNoBar <<
    <<
      \context Voice = "bas-dessus" <<
        \scoreInit
        \override Score.VerticalAxisGroup.remove-first = ##t
        \set Voice . autoBeaming = ##f
        \global \basDessus \includeNotes "bas-dessus"
      >>
      \new Lyrics \lyricsto "bas-dessus" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "bas-dessus" { \includeLyrics "paroles2" }
    >>
    <<
      \context Voice = "taille" <<
        \set Voice . autoBeaming = ##f
        \global \voixTaille \includeNotes "voix-taille"
      >>
      \new Lyrics \lyricsto "taille" { \includeLyrics "paroles3" }
      \new Lyrics \lyricsto "taille" { \includeLyrics "paroles4" }
    >>
    \newStaff << \global \basse \includeNotes "basse" >>
  >>
  \layout {
    #(define tweak-key (*current-piece*))
    \context { \Staff \RemoveEmptyStaves }
  }

  \midi {
    \tempo 4 = 120
  }


}
