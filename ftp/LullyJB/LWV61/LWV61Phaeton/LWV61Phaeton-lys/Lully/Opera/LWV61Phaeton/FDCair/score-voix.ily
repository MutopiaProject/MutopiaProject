\score {
  \new Staff <<
    \global \clef "vdessus"
    \new Voice = "bergere" \with { autoBeaming = ##f } \includeNotes "bergere"
    \new Lyrics \lyricsto "bergere" { \includeLyrics "paroles1" }
    \new Lyrics \lyricsto "bergere" { \includeLyrics "paroles2" }
  >>
  \layout { }
}
