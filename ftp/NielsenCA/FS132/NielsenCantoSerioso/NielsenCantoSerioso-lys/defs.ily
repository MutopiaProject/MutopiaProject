mdim = \markup {\italic dim.}
rall = \markup {\italic rall.}
pocorall = \markup {\italic {poco rall.} }
sempref = \markup {\italic sempre \dynamic f}

tempoMark = #(define-music-function (parser location markp) (string?)
               #{
                 \once \override Score . RehearsalMark #'self-alignment-X = #left
                 \once \override Score.RehearsalMark #'extra-spacing-width = #'(+inf.0 . -inf.0)
                 \mark \markup { \bold $markp }
               #})

outline =
{
  \time 4/4
  \tempoMark "Andante sostenuto"
  s1*14 | \bar "||"

  \tempoMark "Adagio molto"
  s1*14 | \bar "||"

  \tempoMark "Andante sostenuto"
  s1*8 | \bar "||"

  \tempoMark "Allegro"
  s1*3 |

  \tempoMark "Andante"
  s1 |

  \tempoMark "Allegro"
  s1*3 |

  \tempoMark "Andante"
  s1 |

  \tempoMark "Allegro"
  s1*3 |

  \tempoMark "Andante"
  s1*2 | \bar "|."
}

midiOutline =
{
  \tempo 4=52
}
