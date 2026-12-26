\version "2.26.0"
\language "english"

\header {
  title = "The Virtuoso Pianist"
  subtitle = "Part II, Exercise No. 21"
  composer = "Charles-Louis Hanon"
  mutopiatitle = "The Virtuoso Pianist (Part II), Exercise No. 21"
  mutopiacomposer = "HanonCL"
  mutopiainstrument = "Piano"
  source = "Adapted from G. Schirmer, New York, [1900], plate 15538"
  style = "Technique"
  license = "Creative Commons Attribution-ShareAlike 4.0"
  maintainer = "Treble"
  maintainerWeb = "https://treble-app.com"
}

global = { \key c \major \time 4/4 }

right = \absolute {
  \repeat volta 2 {
    \clef bass \tempo 4 = 108 c16-1 \mf d16-2 e16-3 d16-2 c16-1 e16-2 f16-3 g16-4 a16-5 g16-4 f16-3 g16-4 a16-5 g16-4 f16-3 e16-2 | % 1
    d16-1 e16-2 f16-3 e16 d16 f16 g16 a16 b16 a16 g16 a16 b16 a16 g16 f16 | % 2
    e16-1 f16-2 g16-3 f16 e16 g16 a16 b16 c'16 b16 a16 b16 c'16 b16 a16 g16 | % 3
    f16-1 g16-2 a16-3 g16 f16 a16 b16 c'16 d'16 c'16 b16 c'16 d'16 c'16 b16 a16 | % 4
    \clef treble g16-1 a16-2 b16-3 a16 g16 b16 c'16 d'16 e'16 d'16 c'16 d'16 e'16 d'16 c'16 b16 | % 5
    a16-1 b16-2 c'16-3 b16 a16 c'16 d'16 e'16 f'16 e'16 d'16 e'16 f'16 e'16 d'16 c'16 | % 6
    b16-1 c'16-2 d'16-3 c'16 b16 d'16 e'16 f'16 g'16 f'16 e'16 f'16 g'16 f'16 e'16 d'16 | % 7
    c'16-1 d'16-2 e'16-3 d'16 c'16 e'16 f'16 g'16 a'16 g'16 f'16 g'16 a'16 g'16 f'16 e'16 | % 8
    d'16-1 e'16-2 f'16-3 e'16 d'16 f'16 g'16 a'16 b'16 a'16 g'16 a'16 b'16 a'16 g'16 f'16 | % 9
    e'16-1 f'16-2 g'16-3 f'16 e'16 g'16 a'16 b'16 c''16 b'16 a'16 b'16 c''16 b'16 a'16 g'16 | % 10
    f'16-1 g'16-2 a'16-3 g'16 f'16 a'16 b'16 c''16 d''16 c''16 b'16 c''16 d''16 c''16 b'16 a'16 | % 11
    g'16-1 a'16-2 b'16-3 a'16 g'16 b'16 c''16 d''16 e''16 d''16 c''16 d''16 e''16 d''16 c''16 b'16 | % 12
    a'16-1 b'16-2 c''16-3 b'16 a'16 c''16 d''16 e''16 f''16 e''16 d''16 e''16 f''16 e''16 d''16 c''16 | % 13
    b'16-1 c''16-2 d''16-3 c''16 b'16 d''16 e''16 f''16 g''16 f''16 e''16 f''16 g''16 f''16 e''16 d''16 \section | % 14
    g''16-5 f''16-4 e''16-3 f''16-4 g''16-5 e''16-4 d''16-3 c''16-2 b'16-1 c''16-2 d''16-3 c''16-2 b'16-1 c''16-2 d''16-3 e''16-4 | % 15
    f''16-5 e''16-4 d''16-3 e''16 f''16 d''16 c''16 b'16 a'16 b'16 c''16 b'16 a'16 b'16 c''16 d''16 | % 16
    e''16-5 d''16-4 c''16-3 d''16 e''16 c''16 b'16 a'16 g'16 a'16 b'16 a'16 g'16 a'16 b'16 c''16 | % 17
    d''16-5 c''16-4 b'16-3 c''16 d''16 b'16 a'16 g'16 f'16 g'16 a'16 g'16 f'16 g'16 a'16 b'16 | % 18
    c''16-5 b'16-4 a'16-3 b'16 c''16 a'16 g'16 f'16 e'16 f'16 g'16 f'16 e'16 f'16 g'16 a'16 | % 19
    b'16-5 a'16-4 g'16-3 a'16 b'16 g'16 f'16 e'16 d'16 e'16 f'16 e'16 d'16 e'16 f'16 g'16 | % 20
    a'16-5 g'16-4 f'16-3 g'16 a'16 f'16 e'16 d'16 c'16 d'16 e'16 d'16 c'16 d'16 e'16 f'16 | % 21
    g'16-5 f'16-4 e'16-3 f'16 g'16 e'16 d'16 c'16 b16 c'16 d'16 c'16 b16 c'16 d'16 e'16 | % 22
    f'16-5 e'16-4 d'16-3 e'16 f'16 d'16 c'16 b16 a16 b16 c'16 b16 a16 b16 c'16 d'16 | % 23
    \clef bass e'16-5 d'16-4 c'16-3 d'16 e'16 c'16 b16 a16 g16 a16 b16 a16 g16 a16 b16 c'16 | % 24
    d'16-5 c'16-4 b16-3 c'16 d'16 b16 a16 g16 f16 g16 a16 g16 f16 g16 a16 b16 | % 25
    c'16-5 b16-4 a16-3 b16 c'16 a16 g16 f16 e16 f16 g16 f16 e16 f16 g16 a16 | % 26
    b16-5 a16-4 g16-3 a16 b16 g16 f16 e16 d16 e16 f16 e16 d16 e16 f16 g16 | % 27
    a16-5 g16-4 f16-3 g16 a16 f16 e16 d16 c16 d16 e16 d16 c16 d16 e16 f16 | % 28
  }
  r2 c2 \fine | % 29
}

left = \absolute {
  \repeat volta 2 {
    \clef bass c,16-5 \mf d,16-4 e,16-3 d,16-4 c,16-5 e,16-4 f,16-3 g,16-2 a,16-1 g,16-2 f,16-3 g,16-2 a,16-1 g,16-2 f,16-3 e,16-4 | % 1
    d,16-5 e,16-4 f,16-3 e,16 d,16 f,16 g,16 a,16 b,16 a,16 g,16 a,16 b,16 a,16 g,16 f,16 | % 2
    e,16-5 f,16-4 g,16-3 f,16 e,16 g,16 a,16 b,16 c16 b,16 a,16 b,16 c16 b,16 a,16 g,16 | % 3
    f,16-5 g,16-4 a,16-3 g,16 f,16 a,16 b,16 c16 d16 c16 b,16 c16 d16 c16 b,16 a,16 | % 4
    g,16-5 a,16-4 b,16-3 a,16 g,16 b,16 c16 d16 e16 d16 c16 d16 e16 d16 c16 b,16 | % 5
    a,16-5 b,16-4 c16-3 b,16 a,16 c16 d16 e16 f16 e16 d16 e16 f16 e16 d16 c16 | % 6
    b,16-5 c16-4 d16-3 c16 b,16 d16 e16 f16 g16 f16 e16 f16 g16 f16 e16 d16 | % 7
    c16-5 d16-4 e16-3 d16 c16 e16 f16 g16 a16 g16 f16 g16 a16 g16 f16 e16 | % 8
    d16-5 e16-4 f16-3 e16 d16 f16 g16 a16 b16 a16 g16 a16 b16 a16 g16 f16 | % 9
    e16-5 f16-4 g16-3 f16 e16 g16 a16 b16 c'16 b16 a16 b16 c'16 b16 a16 g16 | % 10
    f16-5 g16-4 a16-3 g16 f16 a16 b16 c'16 d'16 c'16 b16 c'16 d'16 c'16 b16 a16 | % 11
    g16-5 a16-4 b16-3 a16 g16 b16 c'16 d'16 e'16 d'16 c'16 d'16 e'16 d'16 c'16 b16 | % 12
    a16-5 b16-4 c'16-3 b16 a16 c'16 d'16 e'16 f'16 e'16 d'16 e'16 f'16 e'16 d'16 c'16 | % 13
    b16-5 c'16-4 d'16-3 c'16 b16 d'16 e'16 f'16 g'16 f'16 e'16 f'16 g'16 f'16 e'16 d'16 | % 14
    g'16-1 f'16-2 e'16-3 f'16-2 g'16-1 e'16-2 d'16-3 c'16-4 b16-5 c'16-4 d'16-3 c'16-4 b16-5 c'16-4 d'16-3 e'16-2 | % 15
    f'16-1 e'16-2 d'16-3 e'16 f'16 d'16 c'16 b16 a16 b16 c'16 b16 a16 b16 c'16 d'16 | % 16
    e'16-1 d'16-2 c'16-3 d'16 e'16 c'16 b16 a16 g16 a16 b16 a16 g16 a16 b16 c'16 | % 17
    d'16-1 c'16-2 b16-3 c'16 d'16 b16 a16 g16 f16 g16 a16 g16 f16 g16 a16 b16 | % 18
    c'16-1 b16-2 a16-3 b16 c'16 a16 g16 f16 e16 f16 g16 f16 e16 f16 g16 a16 | % 19
    b16-1 a16-2 g16-3 a16 b16 g16 f16 e16 d16 e16 f16 e16 d16 e16 f16 g16 | % 20
    a16-1 g16-2 f16-3 g16 a16 f16 e16 d16 c16 d16 e16 d16 c16 d16 e16 f16 | % 21
    g16-1 f16-2 e16-3 f16 g16 e16 d16 c16 b,16 c16 d16 c16 b,16 c16 d16 e16 | % 22
    f16-1 e16-2 d16-3 e16 f16 d16 c16 b,16 a,16 b,16 c16 b,16 a,16 b,16 c16 d16 | % 23
    e16-1 d16-2 c16-3 d16 e16 c16 b,16 a,16 g,16 a,16 b,16 a,16 g,16 a,16 b,16 c16 | % 24
    d16-1 c16-2 b,16-3 c16 d16 b,16 a,16 g,16 f,16 g,16 a,16 g,16 f,16 g,16 a,16 b,16 | % 25
    c16-1 b,16-2 a,16-3 b,16 c16 a,16 g,16 f,16 e,16 f,16 g,16 f,16 e,16 f,16 g,16 a,16 | % 26
    b,16-1 a,16-2 g,16-3 a,16 b,16 g,16 f,16 e,16 d,16 e,16 f,16 e,16 d,16 e,16 f,16 g,16 | % 27
    a,16-1 g,16-2 f,16-3 g,16 a,16 f,16 e,16 d,16 c,16 d,16 e,16 d,16 c,16 d,16 e,16 f,16 | % 28
  }
  r2 c,2 | % 29
}

piano = \new PianoStaff <<
  \new Staff = "right" { \global \right }
  \new Staff = "left" { \global \left }
>>

\score { \piano \layout { } }
\score { \unfoldRepeats \piano \midi { } }
