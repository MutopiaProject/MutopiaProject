\version "2.26.0"

\include "kopp01.ily"
\include "kopp02.ily"
\include "kopp03.ily"
\include "kopp04.ily"
\include "kopp05.ily"
\include "kopp06.ily"
\include "kopp07.ily"
\include "kopp08.ily"
\include "kopp09.ily"
\include "kopp10.ily"
\include "kopp11.ily"
\include "kopp12.ily"
\include "kopp13.ily"
\include "kopp14.ily"
\include "kopp15.ily"
\include "kopp16.ily"
\include "kopp17.ily"
\include "kopp18.ily"
\include "kopp19.ily"
\include "kopp20.ily"
\include "kopp21.ily"
\include "kopp22.ily"
\include "kopp23.ily"
\include "kopp24.ily"
\include "kopp25.ily"
\include "kopp26.ily"
\include "kopp27.ily"
\include "kopp28.ily"
\include "kopp29.ily"
\include "kopp30.ily"
\include "kopp31.ily"
\include "kopp32.ily"
\include "kopp33.ily"
\include "kopp34.ily"
\include "kopp35.ily"
\include "kopp36.ily"
\include "kopp37.ily"
\include "kopp38.ily"
\include "kopp39.ily"
\include "kopp40.ily"
\include "kopp41.ily"
\include "kopp42.ily"
\include "kopp43.ily"
\include "kopp44.ily"
\include "kopp45.ily"
\include "kopp46.ily"
\include "kopp47.ily"
\include "kopp48.ily"
\include "kopp49.ily"
\include "kopp50.ily"
\include "kopp51.ily"
\include "kopp52.ily"
\include "kopp53.ily"
\include "kopp54.ily"
\include "kopp55.ily"
\include "kopp56.ily"
\include "kopp57.ily"
\include "kopp58.ily"
\include "kopp59.ily"
\include "kopp60.ily"

#(set-global-staff-size 18)

\paper
{
  #(define page-breaking ly:minimal-breaking)
  %#(define page-breaking ly:page-turn-breaking)

  %Doesn't play nicely with minimal-breaking
  %ragged-last-bottom = ##f
}

\book
{
  \header
  {
    title = "60 Studies for Low Horn"
    composer = "Georg Kopprasch"
    license = "CC-BY-SA-4.0"
    maintainer = "Jay Anderson"
    mutopiatitle = "60 Studies for Low Horn"
    mutopiacomposer = "KoppraschG"
    mutopiaopus = "Op.6"
    mutopiainstrument = "Horn"
    mutopiastyle = "Classical"
    maintainerEmail = "horndude77@gmail.com"
    maintainerWeb = "http://open-scores.sourceforge.net/"
    lastupdated = "2007-12-04"
    source = "B&H c 5407, d 5407. 1832/1833"
    footer = "Mutopia-2007/12/08-1186"
    tagline = \markup { \override #'(box-padding . 1.0) \override #'(baseline-skip . 2.7) \box \center-column { \small \line { Sheet music from \with-url "http://www.MutopiaProject.org" \line { \teeny www. \hspace #-1.0 MutopiaProject \hspace #-1.0 \teeny .org \hspace #0.5 } • \hspace #0.5 \italic Free to download, with the \italic freedom to distribute, modify and perform. } \line { \small \line { Typeset using \with-url "http://www.LilyPond.org" \line { \teeny www. \hspace #-1.0 LilyPond \hspace #-1.0 \teeny .org } by \maintainer \hspace #-1.0 . \hspace #0.5 Copyright © 2007. \hspace #0.5 Reference: \footer } } \line { \teeny \line { Licensed under the Creative Commons Attribution-ShareAlike 3.0 (Unported) License, for details see: \hspace #-0.5 \with-url "http://creativecommons.org/licenses/by-sa/3.0" http://creativecommons.org/licenses/by-sa/3.0 } } } }
  }
  %Junk midi file inorder to get correct numeric suffix.
  \score
  {
    \new Staff { r4 }
    \midi { }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.1. Moderato}}
      \koppOne
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.2. Moderato}}
      \koppTwo
    }
    \layout { }
    \midi
    {
      \tempo 2 = 72
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.3. \line {Poco Allegro}}}
      \koppThree
    }
    \layout
    {
      indent = 2.0\cm
    }
    \midi
    {
      \tempo 4 = 72
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.4. Allegro}}
      \koppFour
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    \with
    {
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    }
    {
      \koppFourArticulations
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold {No.5.}}
      \koppFive
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.6. Allegro vivace}}
      \koppSix
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    \with
    {
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    }
    {
      \koppSixArticulations
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.7. Adagio}}
      \koppSeven
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.8. Allegro}}
      \koppEight
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    \with
    {
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    }
    {
      \koppEightArticulations
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.9. Tempo Giusto}}
      \koppNine
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.10. Allegro vivace}}
      \koppTen
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    \with
    {
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    }
    {
      \koppTenArticulations
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.11. Maestoso}}
      \koppEleven
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.12. Allegro Moderato}}
      \koppTwelve
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    \with
    {
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    }
    {
      \koppTwelveArticulations
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.13. Allegro}}
      \koppThirteen
    }
    \layout { }
    \midi
    {
      \tempo 4 = 96
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.14. Allegro vivace}}
      \koppFourteen
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.15. Adagio}}
      \koppFifteen
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.16. Moderato}}
      \koppSixteen
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.17. Allegro molto}}
      \koppSeventeen
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.18. Vivace}}
      \koppEighteen
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.19. Allegro}}
      \koppNineteen
    }
    \layout { }
    \midi
    {
      \tempo 4. = 48
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.20. Moderato risoluto}}
      \koppTwenty
    }
    \layout { }
    \midi
    {
      \tempo 4 = 80
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.21. Allegro vivace}}
      \koppTwentyOne
    }
    \layout { }
    \midi
    {
      \tempo 4 = 100
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.22. Adagio espressivo}}
      \koppTwentyTwo
    }
    \layout { }
    \midi
    {
      \tempo 8 = 100
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.23. Moderato}}
      \koppTwentyThree
    }
    \layout { }
    \midi
    {
      \tempo 4 = 100
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.24. Allegro risoluto}}
      \koppTwentyFour
    }
    \layout { }
    \midi
    {
      \tempo 4 = 72
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.25. Andantino}}
      \koppTwentyFive
    }
    \layout { }
    \midi
    {
      \tempo 8 = 220
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.26. Allegro vivace}}
      \koppTwentySix
    }
    \layout { }
    \midi
    {
      \tempo 4 = 96
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.27. Allegro}}
      \koppTwentySeven
    }
    \layout { }
    \midi
    {
      \tempo 4 = 92
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.28. Maestoso}}
      \koppTwentyEight
    }
    \layout { }
    \midi
    {
      \tempo 4 = 72
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.29. Andante}}
      \koppTwentyNine
    }
    \layout { }
    \midi
    {
      \tempo 4 = 60
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.30. Presto}}
      \koppThirty
    }
    \layout { }
    \midi
    {
      \tempo 4 = 60
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.31. Allegro moderato}}
      \koppThirtyOne
    }
    \layout { }
    \midi
    {
      \tempo 4 = 80
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.32. Moderato}}
      \koppThirtyTwo
    }
    \layout { }
    \midi
    {
      \tempo 4 = 60
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.33. Adagio}}
      \koppThirtyThree
    }
    \layout { }
    \midi
    {
      \tempo 4 = 60
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.34. Allegro}}
      \koppThirtyFour
    }
    \layout { }
    \midi
    {
      \tempo 4 = 80
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.35. Allegro}}
      \koppThirtyFive
    }
    \layout { }
    \midi
    {
      \tempo 4 = 60
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.36. Allegro}}
      \koppThirtySix
    }
    \layout { }
    \midi
    {
      \tempo 4 = 72
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    \with
    {
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    }
    {
      \koppThirtySixArticulations
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.37. Allegro}}
      \koppThirtySeven
    }
    \layout { }
    \midi
    {
      \tempo 4 = 60
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.38. Presto}}
      \koppThirtyEight
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.39. Allegro molto.}}
      \koppThirtyNine
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.40. Presto}}
      \koppForty
    }
    \layout { }
    \midi
    {
      \tempo 8 = 220
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      %This make is less readable
      %\accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.41. Allegro moderato.}}
      \koppFortyOne
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.42. Allegro moderato.}}
      \koppFortyTwo
    }
    \layout { }
    \midi
    {
      \tempo 4 = 92
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.43. Allegretto.}}
      \koppFortyThree
    }
    \layout { }
    \midi
    {
      \tempo 4. = 80
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.44. Allegro.}}
      \koppFortyFour
    }
    \layout { }
    \midi
    {
      \tempo 4 = 92
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.45. Allegro vivace}}
      \koppFourtyFive
    }
    \layout { }
    \midi
    {
      \tempo 2 = 72
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.46. Adagio con espressione.}}
      \koppFortySix
    }
    \layout { }
    \midi
    {
      \tempo 4 = 52
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.47. Moderato.}}
      \koppFortySeven
    }
    \layout { }
    \midi
    {
      \tempo 4 = 52
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.48. Allegro Moderato.}}
      \koppFortyEight
    }
    \layout { }
    \midi
    {
      \tempo 4 = 96
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.49. Adagio.}}
      \koppFortyNine
    }
    \layout { }
    \midi
    {
      \tempo 4 = 52
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.50. Presto}}
      \koppFifty
    }
    \layout { }
    \midi
    {
      \tempo 4 = 116
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      %\accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.51. Moderato}}
      \koppFiftyOne
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.52. Allegro vivace.}}
      \koppFiftyTwo
    }
    \layout { }
    \midi
    {
      \tempo 4 = 100
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.53. Largo.}}
      \koppFiftyThree
    }
    \layout { }
    \midi
    {
      \tempo 4 = 52
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.54. Allegro con spirito.}}
      \koppFiftyFour
    }
    \layout { }
    \midi
    {
      \tempo 4 = 92
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.55. Largo.}}
      \koppFiftyFive
    }
    \layout { }
    \midi
    {
      \tempo 4 = 52
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.56. Moderato.}}
      \koppFiftySix
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.57. Moderato.}}
      \koppFiftySeven
    }
    \layout { }
    \midi
    {
      \tempo 4 = 88
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.58. Allegro.}}
      \koppFiftyEight
    }
    \layout { }
    \midi
    {
      \tempo 4 = 92
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.59. Larghetto.}}
      \koppFiftyNine
    }
    \layout { }
    \midi
    {
      \tempo 4 = 48
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Staff.instrumentName = \markup{\bold \center-column {No.60. Moderato.}}
      \koppSixty
    }
    \layout { }
    \midi
    {
      \tempo 4 = 80
      \context
      {
        \Voice
        \remove "Dynamic_performer"
      }
    }
  }
}
