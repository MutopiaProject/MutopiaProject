continuoStaff =
#(define-music-function
  (parser location notes contFigBass)
  (ly:music? ly:music?)
  #{
    \new Staff \with {
      instrumentName = #continuoMarkup
      midiInstrument = #"cello"
    } {
      <<
        \new Voice { #notes }
        \new FiguredBass { #contFigBass }
      >>
    }
  #}
  )
