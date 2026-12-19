\score {
  \new ChoirStaff <<
    \newHaraKiriStaffB <<
      \new Voice = "dessus" \with { autoBeaming = ##f } <<
        \global \clef "vdessus" \includeNotes "voix-dessus"
      >>
      \new Lyrics \lyricsto "dessus" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "dessus" { \includeLyrics "paroles2" }
    >>
    \newHaraKiriStaffB <<
      \new Voice = "bas-dessus" \with { autoBeaming = ##f } <<
        \global \clef "vbas-dessus" \includeNotes "voix-bas-dessus"
      >>
      \new Lyrics \lyricsto "bas-dessus" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "bas-dessus" { \includeLyrics "paroles2" }
    >>
  >>
  \layout { }
}
