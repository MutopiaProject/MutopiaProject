\score {
  \new ChoirStaff <<
    \new Staff <<
      \new Voice = "dessus" \with { autoBeaming = ##f } <<
        \global \clef "vdessus" \includeNotes "voix-dessus"
      >>
      \new Lyrics \lyricsto "dessus" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "dessus" { \includeLyrics "paroles2" }
    >>
    \new Staff <<
      \new Voice = "bas-dessus" \with { autoBeaming = ##f } <<
        \global \clef "vbas-dessus" \includeNotes "voix-bas-dessus"
      >>
      \new Lyrics \lyricsto "bas-dessus" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "bas-dessus" { \includeLyrics "paroles2" }
    >>
    \new Staff <<
      \new Voice = "haute-contre" \with { autoBeaming = ##f } <<
        \global \clef "vhaute-contre" \includeNotes "voix-haute-contre"
      >>
      \new Lyrics \lyricsto "haute-contre" { \includeLyrics "paroles1" }
      \new Lyrics \lyricsto "haute-contre" { \includeLyrics "paroles2" }
    >>
  >>
  \layout { }
}
