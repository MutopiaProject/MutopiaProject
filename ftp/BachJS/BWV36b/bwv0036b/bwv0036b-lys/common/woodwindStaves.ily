fluteStaff =
#(define-music-function
  (parser location notes)
  (ly:music?)
  #{
    \new Staff \with {
      instrumentName = #fluteMarkup
      midiInstrument = #"flute"
    } {
      \new Voice { #notes }
    }
  #}
  )

oboeStaff =
#(define-music-function
  (parser location notes)
  (ly:music?)
  #{
    \new Staff \with {
      instrumentName = #oboeMarkup
      midiInstrument = #"oboe"
    } {
      \new Voice { #notes }
    }
  #}
  )
