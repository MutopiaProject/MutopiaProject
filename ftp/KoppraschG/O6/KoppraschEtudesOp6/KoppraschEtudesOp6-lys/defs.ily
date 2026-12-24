tempoMark = #(define-music-function (markp) (string?)
               #{
                 \once \override Score.RehearsalMark.self-alignment-X = #left
                 \once \override Score.RehearsalMark.extra-spacing-width = #'(+inf.0 . -inf.0)
                 \mark \markup { \smaller \bold $markp }
               #})
