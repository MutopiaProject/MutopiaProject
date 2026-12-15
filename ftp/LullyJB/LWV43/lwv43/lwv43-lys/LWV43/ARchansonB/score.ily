
\score {
  \new StaffGroupNoBar <<
    <<
      \context Voice = "taille" <<
        \set Voice . autoBeaming = ##f
        \scoreInit \global
        \voixTaille \includeNotes "taille"
      >>
      \new Lyrics \lyricsto "taille" { \includeLyrics "taille-paroles1" }
      \new Lyrics \lyricsto "taille" { \includeLyrics "taille-paroles2" }
    >>
    <<
      \context Voice = "basse" <<
        \set Voice . autoBeaming = ##f
        \global
        \basse \includeNotes "voix-basse"
      >>
      \new Lyrics \lyricsto "basse" { \includeLyrics "basse-paroles1" }
      \new Lyrics \lyricsto "basse" { \includeLyrics "basse-paroles2" }
    >>

    \new Staff << \global \basse \includeNotes "basse" >>
  >>
  \header {
    petitTitre = "Deuxième chanson à boire"
    breakbefore = #(break-before?)
  }
  \layout { #(define tweak-key (*current-piece*)) }

  \midi {
    \tempo 2 = 80
  }


}
