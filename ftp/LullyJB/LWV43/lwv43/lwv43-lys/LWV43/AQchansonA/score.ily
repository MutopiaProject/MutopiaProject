
\score {
  \new StaffGroupNoBar <<
    <<
      \context Voice = "haute-contre" <<
        \set Voice . autoBeaming = ##f
        \scoreInit \global
        \voixHauteContre \includeNotes "haute-contre"
      >>
      \new Lyrics \lyricsto "haute-contre" { \includeLyrics "haute-contre-paroles1" }
      \new Lyrics \lyricsto "haute-contre" { \includeLyrics "haute-contre-paroles2" }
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
    petitTitre = "Première chanson à boire"
    breakbefore = #(break-before?)
  }
  \layout { #(define tweak-key (*current-piece*)) }

  \midi {
    \tempo 2 = 80
  }


}
