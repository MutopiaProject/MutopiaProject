tempoMark = #(define-music-function (markp) (string?)
               #{
                 \once \override Score.RehearsalMark.self-alignment-X = #LEFT
                 \once \override Score.RehearsalMark.extra-spacing-width = #'(+inf.0 . -inf.0)
                 \mark \markup { \bold $markp }
               #})

outline =
{
  \time 2/2
  \tempoMark "Mässig"
  s1*209 | \bar "|."
}
