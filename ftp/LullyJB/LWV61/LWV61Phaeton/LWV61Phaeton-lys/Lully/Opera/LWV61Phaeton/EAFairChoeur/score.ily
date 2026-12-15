\score {
  \new StaffGroupNoBar <<
    \new StaffGroupNoBracket <<
      \newHaraKiriStaff << \global \clef "dessus" \includeNotes "dessus" >>
      \newHaraKiriStaff << \global \clef "haute-contre" \includeNotes "haute-contre" >>
      \newHaraKiriStaff << \global \clef "taille" \includeNotes "taille" >>
      \newHaraKiriStaff << \global \clef "quinte" \includeNotes "quinte" >>
    >>
    \newHaraKiriStaffB <<
      \new Voice = "dessus" \with { autoBeaming = ##f } <<
        \global \clef "vdessus" \includeNotes "voix-dessus"
      >>
      \new Lyrics \lyricsto "dessus" { \includeLyrics "paroles1" \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "dessus" { \includeLyrics "paroles2" \includeLyrics "paroles2" }
    >>
    \newHaraKiriStaffB <<
      \new Voice = "haute-contre" \with { autoBeaming = ##f } <<
        \global \clef "vhaute-contre" \includeNotes "voix-haute-contre"
      >>
      \new Lyrics \lyricsto "haute-contre" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "haute-contre" { \includeLyrics "paroles2" }
    >>
    \newHaraKiriStaffB <<
      \new Voice = "taille" \with { autoBeaming = ##f } <<
        \global \clef "vtaille" \includeNotes "voix-taille"
      >>
      \new Lyrics \lyricsto "taille" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "taille" { \includeLyrics "paroles2" }
    >>
    \newHaraKiriStaffB <<
      \new Voice = "basse" \with { autoBeaming = ##f } <<
        \global \clef "vbasse" \includeNotes "voix-basse"
      >>
      \new Lyrics \lyricsto "basse" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "basse" { \includeLyrics "paroles2" }
    >>
    \new Staff <<
      {
        s2.*7 s2. s2. s2.*19 s2. s2. \break
        s2.*8 s2.*16 \break
      }
      \global \clef "basse" \includeNotes "basse-continue"
      \includeFigures "chiffres"
    >>
  >>
  \layout { }
  \midi { }
}
