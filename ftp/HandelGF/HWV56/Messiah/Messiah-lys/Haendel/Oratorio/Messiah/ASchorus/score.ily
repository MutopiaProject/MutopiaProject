\score {
  \new StaffGroupNoBar <<
    \new StaffGroupNoBracket <<
      \new StaffGroup <<
        \new Staff <<
          \instrumentName \markup "Tromba I"
          \global \clef "treble" \includeNotes "tromba1"
        >>
        \new Staff <<
          \instrumentName \markup "Tromba II"
          \global \clef "treble" \includeNotes "tromba2"
        >>
      >>
      \new StaffGroup <<
        \new Staff <<
          \instrumentName \markup "Violino I"
          \global \clef "treble" \includeNotes "violino1"
        >>
        \new Staff <<
          \instrumentName \markup "Violino II"
          \global \clef "treble" \includeNotes "violino2"
        >>
        \new Staff <<
          \instrumentName \markup Viola
          \global \clef "alto" \includeNotes "viola"
        >>
      >>
    >>
    \new ChoirStaff <<
      \new Staff \withLyrics <<
        { s1^"c. Oboe I & II unis." }
        \characterName \markup Canto
        \global \clef "treble" \includeNotes "vcanto"
      >> \includeLyrics "lyrics1"
      \new Staff \withLyrics <<
        \characterName \markup Alto
        \global \clef "treble" \includeNotes "valto"
      >> \includeLyrics "lyrics2"
      \new Staff \withLyrics <<
        \characterName \markup Tenore
        \global \clef "G_8" \includeNotes "vtenore"
      >> \includeLyrics "lyrics3"
      \new Staff \withLyrics <<
        \characterName \markup Basso
        \global \clef "bass" \includeNotes "vbasso"
      >> \includeLyrics "lyrics4"
    >>
    \new Staff <<
      \instrumentName \markup Bassi
      \global \clef "bass" \includeNotes "bassi"
      \includeFigures "figures"
    >>
  >>
  \layout { indent = \largeindent }
  \midi { }
}
