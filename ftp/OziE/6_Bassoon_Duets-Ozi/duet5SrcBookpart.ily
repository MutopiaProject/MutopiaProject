duetFive = \bookpart {
  \header {
    title = "Six Duos pour deux bassons"
    subtitle="Facsimili"
    subsubtitle=\subsubTitleMarkup
  }
  \tocPlayerItem
  \tocItem version.player.duetFive \markup "V Duo"
  \score {
    \header {
      piece=\firstMovementPiece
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
  \score {
    \header {
      piece=\secondMovementPiece
      breakbefore=##t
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
