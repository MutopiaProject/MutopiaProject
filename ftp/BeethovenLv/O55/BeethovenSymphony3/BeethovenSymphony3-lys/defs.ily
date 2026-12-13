\version "2.12.2"

%define movement names.
MvtI = ""
MvtII = "Marcia funebre"
MvtIII = "Scherzo"
MvtIV = "Finale"

% tremolo functions
#(define (tremolo-repeat-count dur music)
   (let* ((elements (ly:music-property music 'elements))
          (music-dur (ly:music-property (car elements) 'duration))
          (length (ly:duration-log music-dur))
          (dots (ly:duration-dot-count music-dur))
          (beats (* (- 2 (/ 1 (expt 2 dots))) (/ 4 (expt 2 length)))))
     (* beats (/ dur 4))))

#(define (make-tremolo dur music)
   (make-music
    'TremoloRepeatedMusic
    'elements
    '()
    'repeat-count
    (tremolo-repeat-count dur music)
    'element
    music))

#(define (tremoloize dur music)
   (if (eq? (ly:music-property music 'name) 'EventChord)
       (make-tremolo dur music)
       music))

%dur is 8, 16, 32, etc.
tremolos = #(define-music-function (parser location dur mus) (integer? ly:music?)
              (music-map (lambda (x) (tremoloize dur x)) mus))

#(define (unfold-tremolos mus)
   (if (eq? (ly:music-property mus 'name) 'TremoloRepeatedMusic)
       (unfold-repeats mus)
       mus))

unfoldTremolos = #(define-music-function (parser location mus) (ly:music?)
                    (music-map unfold-tremolos mus))
% end tremolo functions

crescTextSempreCresc = {
  \set crescendoText = \markup { \italic {sempre cresc.} }
  \set crescendoSpanner = #'text
  \override DynamicTextSpanner #'style = #'dashed-line
}
crescTextDolceCresc = {
  \set crescendoText = \markup { \italic {dolce cresc.} }
  \set crescendoSpanner = #'text
  \override DynamicTextSpanner #'style = #'dashed-line
}
semprePiuP = #(make-dynamic-script (markup #:normal-text #:italic "sempre più" #:dynamic "p"))
semprePiuF = #(make-dynamic-script (markup #:normal-text #:italic "sempre più" #:dynamic "f"))
semprePP = #(make-dynamic-script (markup #:normal-text #:italic "sempre" #:dynamic "pp"))
sempreP = #(make-dynamic-script (markup #:normal-text #:italic "sempre" #:dynamic "p"))
sempreF = #(make-dynamic-script (markup #:normal-text #:italic "sempre" #:dynamic "f"))
mSempreF = \markup {\italic sempre \dynamic f}
piuF = #(make-dynamic-script (markup #:normal-text #:italic "più" #:dynamic "f"))
pConEspressione = #(make-dynamic-script (markup #:dynamic "p" #:normal-text #:italic "con espressione"))
pDolce = #(make-dynamic-script (markup #:dynamic "p" #:normal-text #:italic "dolce"))
mSemprePianissimoStaccato = \markup{\dynamic pp \italic {sempre pianissimo e staccato}}
mSempreStaccato = \markup{\italic {sempre staccato}}
mSempreLegato = \markup{\italic {sempre legato}}
mEspr = \markup{\italic espress.}
mDolce = \markup{\italic dolce}
pizz = \markup{\italic pizz.}
arco = \markup{\italic arco}
sottoVoce = \markup{\italic {sotto voce}}
moltoMarcato = \markup{\italic {molto marcato}}
staccatoFour = \markup{\musicglyph #"scripts.staccato" \musicglyph #"scripts.staccato" \musicglyph #"scripts.staccato" \musicglyph #"scripts.staccato"}
staccatoSix = \markup{\musicglyph #"scripts.staccato" \musicglyph #"scripts.staccato" \musicglyph #"scripts.staccato" \musicglyph #"scripts.staccato" \musicglyph #"scripts.staccato" \musicglyph #"scripts.staccato"}

tempoMark = #(define-music-function (parser location markp) (string?)
               #{
                 \once \override Score . RehearsalMark #'self-alignment-X = #left
                 \once \override Score.RehearsalMark #'extra-spacing-width = #'(+inf.0 . -inf.0)
                 \mark \markup { \smaller \bold $markp }
               #})

rMark = #(define-music-function (parser location markp) (string?)
           #{
             \mark \markup { \box \bold $markp }
           #})

rehearsalMarksMvtI =
{
  s2.*4 |
  \repeat volta 2
  {
    s2.*40 |

    \rMark "A"
    s2.*20 |

    \rMark "B"
    s2.*18 |

    \rMark "C"
    s2.*26 |

    \rMark "D"
    s2.*23 |

    \rMark "E"
    s2.*20 |
  }
  \alternative
  {
    {s2.*4}
    {s2.*2}
  }
  s2.*32 |

  \rMark "F"
  s2.*34 |

  \rMark "G"
  s2.*28 |

  \rMark "H"
  s2.*32 |

  \rMark "I"
  s2.*42 |

  \rMark "K"
  s2.*40 |

  \rMark "L"
  s2.*36 |

  \rMark "M"
  s2.*50 |

  \rMark "N"
  s2.*20 |

  \rMark "O"
  s2.*18 |

  \rMark "P"
  s2.*26 |

  \rMark "Q"
  s2.*23 |

  \rMark "R"
  s2.*16 |

  \rMark "S"
  s2.*44 |

  \rMark "T"
  s2.*36 |

  \rMark "U"
  s2.*16 |

  \rMark "V"
  s2.*26 |

  \rMark "W"
  s2.*19 |
}

outlineMvtI =
<<
  \rehearsalMarksMvtI
  {
    \override Score.PaperColumn #'keep-inside-line = ##t
    \override Score.NonMusicalPaperColumn #'keep-inside-line = ##t
    \time 3/4
    \tempo "Allegro con brio" 2. = 60
    s2.*4
    \repeat volta 2
    {
      s2.*147
    }
    \alternative
    {
      {s2.*4}
      {s2.*2}
    }
    s2.*538 \bar "|."
  }
>>

rehearsalMarksMvtII =
{
  \partial 8 s8
  s2*16 |

  \rMark "A"
  s2*34 |

  \rMark "B"
  s2*18 |

  %Maggiore
  s2*10 |

  \rMark "C"
  s2*26 |

  %Minore
  s2*25 |

  \rMark "D"
  s2*20 |

  \rMark "E"
  s2*23 |

  \rMark "F"
  s2*22 |

  \rMark "G"
  s2*14 |

  \rMark "H"
  s2*38 |
  s4.
}

outlineMvtII =
<<
  \rehearsalMarksMvtII
  {
    #(override-auto-beam-setting '(end 1 24 2 4) 1 8)
    #(override-auto-beam-setting '(end 1 24 2 4) 2 8)
    #(override-auto-beam-setting '(end 1 24 2 4) 3 8)
    #(override-auto-beam-setting '(end 1 48 2 4) 1 8)
    #(override-auto-beam-setting '(end 1 48 2 4) 2 8)
    #(override-auto-beam-setting '(end 1 48 2 4) 3 8)
    \override Score.SpacingSpanner #'base-shortest-duration = #(ly:make-moment 1 16)
    \override Score.PaperColumn #'keep-inside-line = ##t
    \override Score.NonMusicalPaperColumn #'keep-inside-line = ##t
    \tempo "Adagio assai" 8 = 80
    \time 2/4
    \partial 8 s8
    s2*68 \bar "||"
    \tempoMark "Maggiore"
    s2*36 \bar "||"
    \tempoMark "Minore"
    \grace {s32*3}
    s2*142 |
    s4. \bar "|."
  }
>>

rehearsalMarksMvtIII =
{
  \partial 4 s4
  s2.*30 |
  \repeat volta 2
  {
    s2.*62 |

    \rMark "A"
    s2.*34 |

    \rMark "B"
    s2.*36 |
  }
  \alternative
  {
    { s2.*4 | }
    { s2.*3 | s4 s }
  }

  %Trio
  s4 |
  s2.*32 |
  \repeat volta 2
  {
    s2.*55 |
    s2. |
  }
  \alternative
  {
    { s2.*6 | }
    { s2. | }
  }
  s2.*95 |

  \rMark "C"
  s2.*30 |

  %Alla breve
  s1*4 |

  %3/4
  s2.*38 |

  %Coda
  s2.*20 |
}

outlineMvtIII =
<<
  \rehearsalMarksMvtIII
  {
    \override Score.PaperColumn #'keep-inside-line = ##t
    \override Score.NonMusicalPaperColumn #'keep-inside-line = ##t
    \time 3/4
    \tempo "Allegro vivace" 2. = 116
    \partial 4 s4
    s2.*30 |
    \repeat volta 2
    {
      s2.*132 |
    }
    \alternative
    {
      { s2.*4 | }
      { s2.*3 | s4 s \bar "||" }
    }

    \tempoMark "Trio"
    s4 |
    s2.*32 |
    \repeat volta 2
    {
      s2.*55 | \bar "||"
      s2. |
    }
    \alternative
    {
      { s2.*6 | }
      { s2. | }
    }
    s2.*125 \bar "||"

    \time 2/2
    \tempo "Alla breve" 1 = 116
    s1*4 \bar "||"

    \time 3/4
    \set Score.tempoHideNote = ##t
    \tempo 2. = 116
    s2.*38 |

    \tempoMark "Coda"
    s2.*20 | \bar "|."
  }
>>

rehearsalMarksMvtIV =
{
  s2*44 |

  \repeat volta 2
  {
    s2*6 |
  }
  \alternative
  {
    { s2*2 | }
    { s4 s8 }
  }
  \repeat volta 2
  {
    s8 |
    s2*7 |
    s4 s8
  }
  \repeat volta 2
  {
    s8 |
    s2*7 |
    s4 s8
  }
  \repeat volta 2
  {
    s8 |
    s2*7 |
    s4 s8
  }
  s8 |
  s2*31 |

  \rMark "A"
  s2*68 |

  \rMark "B"
  s2*36 |

  \rMark "C"
  s2*43 |

  \rMark "D"
  s2*61 |

  \rMark "E"
  s2*33 |
  s4.

  %Poco Andante
  s8 |
  s2*32 |

  \rMark "F"
  s2*15 |

  \rMark "G"
  s2*35 |

  %Presto
  s2*43 |
}

outlineMvtIV =
<<
  \rehearsalMarksMvtIV
  {
    \override Score.PaperColumn #'keep-inside-line = ##t
    \override Score.NonMusicalPaperColumn #'keep-inside-line = ##t
    \time 2/4
    \tempo "Allegro molto" 2 = 76
    \grace {s16 s16}
    s2*44 |

    \repeat volta 2
    {
      s2*6 |
    }
    \alternative
    {
      { s2*2 | }
      { s4 s8 }
    }
    \repeat volta 2
    {
      s8 |
      s2*7 |
      s4 s8
    }
    \repeat volta 2
    {
      s8 |
      s2*7 |
      s4 s8
    }
    \repeat volta 2
    {
      s8 |
      s2*7 |
      s4 s8
    }
    s8 |
    s2*272
    s4.
    \tempo "Poco Andante" 8 = 108
    s8 | \noBreak
    s2*82 | \bar "||"
    \tempo "Presto" 4 = 116
    s2*43 | \bar "|."
  }
>>
