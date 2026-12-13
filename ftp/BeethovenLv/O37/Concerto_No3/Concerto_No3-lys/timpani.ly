\version "2.19.46"

timpani = {
  \set Staff.instrumentName = \markup { \column { "Timpani" "in C.G." } }
  \set Staff.midiInstrument = "timpani"
  \clef bass
  \key c \major
  \time 4/4
  R1 R1 R1 R1 R1 R1 R1 R1 R1 r4 c8.\sf c16 c4 c c r r2 R1 R1
  r4 g,8.\sf g,16 g,4 g, c4\staccato c\ff\staccato c\staccato g,\staccato c4 r r2
  R1 R1 g,4\p r g, r c r r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 r4 g,4\p g, g,
  c4 r g, r c r r c g, g, g, g, c r r r8 c c2:16\sf c4 r8 c c2:16\sf c4 r8 c g,4 g, g, g, c r r2
  R1 R1 r2 g,8_\markup { \italic "cresc." } g, g, g,
  c4\f\staccato c\staccato c\staccato g,\staccato c\staccato r r2 R1
  r4 c\p c c c\f r r2 R1 R1 g,4\f r r2 R1 r4 g, g, g, c\ff c r c r c r g, c r r2 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 r4
  c4_\markup { \italic "cresc." } c c g,2:16\f g,2:16
  c4\ff r r2 R1 c4 r8 g, c4 r8 g, c4 r r r8 g, c4 r r r8 g, c4 r r2 c4\ff r c r
  c2^\fermata r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 c4\pp r8 g, c4 r8 c g,4 r r2 c4\pp r8 g, c4 r8 c g,4 r r2 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  c4\ff r c r c2^\trill c4\staccato c\staccato
  c4\staccato r8 g,\staccato c4\staccato r8 g,\staccato c4\staccato r r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  c4\p r g, r c r r2 r4 g, g, g, c c c c c2:16\sf c4 r8 c c2:16\sf c4 r8 c g,4\f g, g, g, c g, c r
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  r2 r4 r8 g,8\p\staccato c4\staccato r4 r r8 g,\staccato c4\staccato r4 r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 c4\f r r2 R1 r4 c4\p c c c r r2 R1 R1
  g,4\f r r2 R1 r4 g, g, g, c4\ff r r r8. c16 c4.. c16 c4.. c16 c4.. c16 c4.. c16 c2:16 c2:16 g,2\sf^\fermata r2^\fermata
  c4\pp r8 g, c4 r8 g, c4 r r2 c4 r8 g, c4 r8 g, c4 r r2 c4 r8 g, c4 r8 g, c4 r r2 c4 r8 g, c4 r8 g, c4 r r2
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  c16\ff c c c c4:16 c2:16 c2:16 g,2:16 c4 r c\staccato r r2 c4\staccato r r2 c4 r c4 r c r
  c4 r r r8 r16 c16\ff c4 r r r8 r16 c c1^\fermata \bar "|."
}
