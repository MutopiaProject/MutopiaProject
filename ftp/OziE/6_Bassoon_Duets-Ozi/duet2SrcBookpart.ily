duetTwoFirstMovement = \bookpart {
  \header {
    title = "Six Duos pour deux bassons"
    subtitle="Facsimile"
    subsubtitle=\subsubTitleMarkup
  }
  \tocItem version.player.duetTwo \markup "II Duo"
  \score {
    \header {
      piece=\firstMovementPiece
      breakbefore=##f
    }
    \new Staff
    {
      \compressMMRests {
        \set Staff.instrumentName = \instrument
        \restStyle
        \firstMovement
      }
    }
  }
}
duetTwoSecondMovement= \bookpart {
  \score {
    \header {
      piece=\secondMovementPiece
      breakbefore=##f
    }

    \new Staff
    {
      \compressMMRests {
        \set Staff.instrumentName = \instrument
        \restStyle
        \secondMovement
      }
    }
  }
}
