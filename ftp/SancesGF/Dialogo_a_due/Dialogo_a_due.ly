% Created on Sun May 18 14:48:26 CEST 2008
\version "2.11.48"

\header {
  title = "Dialogo a due. Pastor e Ninfa"
  composer = "G. F. Sances (1600-1679)"
  mutopiatitle = "Dialogo a due. Pastor e Ninfa"
  mutopiacomposer = "SancesGF"
  mutopiainstrument = "Voice (Soprano, Tenor) and Basso Continuo"
  date = "1649"
  source = "Capricci poetici di Gioan Felice Sances, Venetia, Gardano, 1649"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  maintainer = "Björn Sothmann"
  maintainerEmail = "bjoern.sothmann@rub.de"
  maintainerWeb = "http://www.tp3.rub.de/~bjoerns"
  footer = "Mutopia-2008/06/15-1461"
  tagline = \markup { \override #'(box-padding . 1.0) \override #'(baseline-skip . 2.7) \box \center-align { \small \line { Sheet music from \with-url #"http://www.MutopiaProject.org" \line { \teeny www. \hspace #-1.0 MutopiaProject \hspace #-1.0 \teeny .org \hspace #0.5 } • \hspace #0.5 \italic Free to download, with the \italic freedom to distribute, modify and perform. } \line { \small \line { Typeset using \with-url #"http://www.LilyPond.org" \line { \teeny www. \hspace #-1.0 LilyPond \hspace #-1.0 \teeny .org } by \maintainer \hspace #-1.0 . \hspace #0.5 Copyright © 2008. \hspace #0.5 Reference: \footer } } \line { \teeny \line { Licensed under the Creative Commons Attribution-ShareAlike 4.0 International License, for details see: \hspace #-0.5 \with-url #"http://creativecommons.org/licenses/by-sa/4.0" http://creativecommons.org/licenses/by-sa/4.0 } } } }
}

\include "deutsch.ly"

verseS= \lyricmode {
  E che vuoi da me, che vuoi da me, che vuoi da me?
  Nò, nò, nò, nò, nò, nò, nò, nò.
  Il dis -- si pur te -- ste, il dis -- si pur te -- ste, nò, nò, nò, nò, nò, nò, nò, nò, ch'io non t'a -- mo, nò ch'io non t'a -- mo, nò, nò, nò ch'io non t'a -- mo, nò ch'io non t'a -- mo, nò, nò, nò, nò ch'io non t'a -- mo, nò ch'io non t'a -- mo.
  Tu sei trop -- po_im -- por -- tun, tu sei trop -- po_im -- por -- tun, tu sei trop -- po_im -- por -- tun, per -- che non vuò, per -- che non vuò, tu sei trop -- po_im -- por -- tun, tu sei trop -- po_im -- por -- tun, per -- che non vuò, per -- che non vuò.
  Mo -- ri pur, mo -- ri pur, mo -- ri pur.
  Hor te pre -- di_il mio stral.
  Fer -- ma, fer -- ma, fer -- ma, fer -- ma, fer -- ma, fer -- ma, oi -- me, oi -- mè che fa -- i, che fa -- i, che fa -- i.
  No, no, no, no, no, no damm' il mio stral.
  No, no, no, no, no, no damm' il mio stral.
  Non più, non più, non più, non più, non più, non più damm' il mio stral che la mia man t'uc -- ci -- de -- rà, che la mia man t'uc -- ci -- de -- rà, damm' il mio stral che la mia man t'uc -- ci -- de -- rà.
  Snu -- da_il pet -- to.
  Ah che pur m'ha vin -- ta, che pur m'ha vin -- ta la tua gran fe -- de, m'ha vin -- ta la tua gran fe -- de, ah che pur m'ha vin -- ta la tua gran fe -- de. An -- dian -- ne sù, an -- dian -- ne sù à cor frut -- ti di gio -- ia e di pie -- tà, e di pie -- tà, an -- dian -- ne sù a cor frut -- ti di gio -- ia e di pie -- tà, an -- dian -- ne sù, an -- dian -- ne sù a cor frut -- ti di gio -- ia e di pie -- tà, e di pie -- tà, e di pie -- tà, an -- dian -- ne sù, an -- dian -- ne sù a cor frut -- ti di gio -- ia e di pie -- tà, e di pie -- tà a cor frut -- ti di gio -- ia e di pie -- tà, e di pie -- tà a cor frut -- ti di gio -- ia e di pie -- tà, e di pie -- tà, e di pie -- tà, a cor frut -- ti di gio -- ia e di pie -- tà, a cor frut -- ti di gio -- ia, di gio -- ia e di pie -- tà, a cor frut -- ti di gio -- ia, a cor frut -- ti di gio -- ia e di pie -- tà.
}

verseT= \lyricmode {
  Nin -- fa, nin -- fa,
  non m'a -- mi, non m'a -- mi?
  Di_il ver non m'a -- mi, non m'a -- mi, non m'a -- mi?
  Ah ri -- gi -- da ah ri -- gi -- da e per -- che, e per -- che, ri -- gi -- da, ri -- gi -- da e per -- che?
  Io mo -- ro, io mo -- ro, io mo -- ro.
  Si ch'io mo -- ro, si ch'io mo -- ro, si ch'io mo -- ro, si ch'io mo -- ro, m'uc -- ci -- de -- rei, m'uc -- ci -- de -- rei, m'uc -- ci -- de -- rei, s'ha -- ves -- si l'ar -- co.
  Da -- mel, da -- mel o cru -- da, da -- mel, da -- mel o cru -- da, da -- mel, da -- mel, da -- mel, da -- mel o cru -- da.
  Quel ch'a te pia -- ce io fo, quel ch'a te pia -- ce io fo, quel ch'a te pia -- ce io fo.
  No, no, no, no, no, no vuò mo -- rir, vuò mo -- rir, vuò mo -- rir.
  No, no, no, no, no, no vuò mo -- rir, vuò mo -- rir, vuò mo -- rir, vuò mo -- rir.
  Si, si, si, si, si, si, si, si, mor -- rò più lie -- to uc -- ci -- di tu, mor -- rò più lie -- to, mor -- rò più lie -- to, mor -- rò più lie -- to uc -- ci -- di tu, mor -- rò più lie -- to, mor -- rò più lie -- to uc -- ci -- di tu.
  Ec -- co_il nu -- do.
  An -- dian -- ne sù, an -- dian -- ne sù a cor frut -- ti di gio -- ia e di pie -- tà, e di pie -- tà, e di pie -- tà, an -- dian -- ne sù a cor frut -- ti di gio -- ia e di pie -- tà, e di pie -- tà, a cor frut -- ti di gio -- ia e di pie -- tà, e di pie -- tà, a cor frut -- ti di gio -- ia e di pie -- tà, e di pie -- tà, e di pie -- tà, a cor frut -- ti di gio -- ia e di pie -- tà, a cor frut -- ti di gio -- ia e di pie -- tà, a cor frut -- ti di gio -- ia e di pie -- tà.
}

staffSoprano = \new Staff  {
  \time 4/2
  \override Score.MetronomeMark #'stencil = ##f
  \tempo 4 = 120
  \set Staff.instrumentName="Soprano"
  \set Staff.midiInstrument="oboe"
  \key c \major
  \clef treble
  \relative c' {
    \context Voice = "melodySop" {
      \dynamicUp
      \autoBeamOff
      R\breve*2 |
      \time 4/4 \tempo 4=80
      e8 a a8. gis16 h8 h h8. a16 |
      c8 c c8. h16 d2 |
      \time 4/2 \tempo 4=120
      R\breve*2 |
      \time 4/4 \tempo 4=80
      r8 e, a4 r8 h c4 |
      r8 c d d e2 |
      \time 4/2 \tempo 4=120
      R\breve |
      \time 4/4 \tempo 4=80
      R1 |
      r2 r4 e, |
      a8 g g8. fis16 fis4. a8 |
      d8 c c h h4. d,8 |
      g h d4 r8 g, h d |
      g f16 e d8 d g f16 e d4 |
      c2 r4 e8 e |
      e4 d8 c h h r e |
      d c h4 a2 |
      r4 d d d |
      d8 c16 h a8 a r d c h |
      a4 g r2 |
      \time 4/2 \tempo 4=120
      R\breve*3 |
      \time 3/2 \tempo 2=160
      r2 e g g g fis |
      g h d d d cis |
      d fis, a a a gis |
      a1. r2 g4\melisma a h g\melismaEnd |
      a2 h\melisma c4 d\melismaEnd c2 a4\melisma h c a\melismaEnd |
      h2 cis\melisma d4 e\melismaEnd d2 fis, a |
      a a gis a c e |
      e e dis e1 d2 |
      c2 a1 g d'2 |
      c a1 g r2 |
      \time 4/2 \tempo 4=120
      R\breve*3 |
      r4 c8 g a4 d8 a h4 e8 h cis2 |
      \time 4/4 \tempo 4=100
      R1*2 |
      \time 4/2 \tempo 4=120
      R\breve*2 |
      \time 4/4 \tempo 4=100
      R1 |
      \time 4/2 \tempo 4=120
      r2 r8 a d4 h8 c16 d e[\melisma d c h] a8[ h16 c d c h a] |
      \time 4/4
      g8[ a16 h] c8[ d16 e] f[ e d c] h8[ c16 d] |
      e[ d c h] a8[ h16 c] d2\melismaEnd |
      \time 3/2 \tempo 2=160
      R1.*12 |
      \time 4/4 \tempo 4=100
      d16 c h a g8 g e'16 d c h a8 a |
      \time 4/2 \tempo 4=120
      r4 d h2 r4 e c4. d8 |
      \time 4/4 \tempo 4=100
      e4\melisma d\melismaEnd c r8 e |
      a,4 a8 g a2 |
      h4 r r2 |
      R1*3 |
      r8 d, g16 a h c d8 d c d |
      h4 r r2 |
      R1 |
      r8 e, a16 h c d e8 e d e |
      c2 r |
      R1*2 |
      r2 r8 e, a e |
      fis2 r8 a d a |
      h2 r8 h e h |
      cis2 e4 cis8 d |
      h8 h c d e[ d] c[ h] |
      a4. g8 g g a h |
      c[ h] a[ g] fis4. e8 |
      e2 e'4 d8 e |
      c c d e f[e] d[ c] |
      h4. a8 a2 |
      R1*11 |
      r4 a8 h c4 c |
      R1 |
      r4 e4. d8 d c |
      c c16 h h8 a a a16 g g8 fis |
      fis2 e |
      r4 a a8 g16 g g8. fis16 |
      fis8 fis d'4. c8 c h |
      h h16 a a8 a a2 |
      g1 |
      \time 3/2 \tempo 2=160
      d'2 c2. d4 |
      h1. |
      e2 d2. e4 |
      c2 e e |
      d2. e4 d2 |
      c2 h c |
      c h\melisma c\melismaEnd |
      a fis\melisma g\melismaEnd |
      g fis\melisma g\melismaEnd |
      e1. |
      a2 g2. a4 |
      fis2 d' d |
      c2. d4 c2 |
      h a h |
      h a\melisma h\melismaEnd |
      g1. |
      R1. |
      g2 f2. g4 |
      e1. |
      a2 g2. a4 |
      fis2 a a |
      g2. a4 g2 |
      fis fis e |
      e1 e2 |
      fis gis\melisma a\melismaEnd |
      a1 gis2 |
      a fis\melisma g\melismaEnd |
      g fis\melisma g\melismaEnd |
      g1. |
      a2 g2. a4 |
      fis1. |
      g2 f2. g4 |
      e2 e' e |
      d2. e4 d2 |
      c c c |
      c h\melisma c\melismaEnd |
      c h\melisma c\melismaEnd |
      c h\melisma c\melismaEnd |
      c e e |
      d2. e4 d2 |
      c h c |
      c h\melisma c\melismaEnd |
      a4\melisma g a h c a |
      d2. e4 d c |
      h2\melismaEnd c1 |
      c2 h\melisma c\melismaEnd |
      a1. |
      r2 d d |
      c2. d4 c2 |
      h4\melisma c h a g f |
      e2. d4 e fis |
      g2\melismaEnd g g |
      g fis\melisma g\melismaEnd |
      g1.~ |
      g |
      r2 g1 |
      g2 fis\melisma g\melismaEnd |
      g g1 |
      g2 fis\melisma g\melismaEnd |
      \time 4/4 \tempo 4=100
      g2 r |
      r4 g'8 g f4. g16 f |
      e[\melisma f g f] e[ d c h] a[ c d e] f8[ e16 f] |
      d8[e16 f] g8[f16 g] e4\melismaEnd e8 f |
      f4 e8\melisma f\melismaEnd d4 d8 d |
      c4. d16 c h[\melisma c h a] g[ f e d] |
      e4~ e16[ d e f] g4\melismaEnd g8 g |
      g8[\melisma a16 h] c8[ h16 c] a8[ h16 c] d8[ c16 h] |
      h4\melismaEnd h8 c c4 h8\melisma c\melismaEnd |
      a4 a8 a g4. g16 g |
      fis[\melisma g a g] fis[ d e fis] g[ a h c] a[ g fis e] |
      d8\melismaEnd d d' d c4. d16 c |
      h[\melisma c d c] h[ a g f] e8[ e'16 d] c[ h a g] |
      fis2\melismaEnd fis4 g |
      g2. fis4 |
      g1 |
    }

    \bar "|."
  }

}
staffTenor = \new Staff  {
  \set Staff.instrumentName="Tenor"
  \set Staff.midiInstrument="oboe"
  \key c \major
  \clef "G_8"
  \relative c' {
    \context Voice = "melodyTen" {
      \dynamicUp
      \autoBeamOff
      d1 h e cis |
      \time 4/4
      R1*2 |
      \time 4/2
      r4 d g,1 f4 f' |
      d2.\melisma e4\melismaEnd cis1 |
      \time 4/4
      R1*2 |
      \time 4/2
      r4 e h4. gis8 a2.\melisma h4\melismaEnd |
      \time 4/4
      gis4. e'8 e4 e8 d |
      e4 e r2 |
      R1*9 |
      r2 r4 d |
      \time 4/2
      e2. fis,4 gis e' f2~ |
      f4 c d g8 d e4 c8 g a2 |
      c8 d16 e f8. e16 d4 f8 c d1 |
      \time 3/2
      R2.*40 |
      \time 4/2
      r4 d g,2~\melisma g8[ a16 g] f4\melismaEnd e2 |
      r4 c' f,2~\melisma f8[ g16 f] es4\melismaEnd d2 |
      r4 g es4.\melisma f16[ es] d1\melismaEnd |
      c2 r r1 |
      \time 4/4
      r4 e'8 f d d d e |
      c c c d h h h a |
      \time 4/2
      b4.\melisma c16[ b] a2\melismaEnd g1 |
      r8 d e8. fis16 g2 r8 a h c d2 |
      \time 4/4
      r8 d e f g g, g fis |
      \time 4/2
      a4 a r2 r1 |
      \time 4/4
      R1*2 |
      \time 3/2
      r2 d c |
      h2. a4 g2 |
      fis d r |
      r d' c |
      h2. a4 g2 |
      fis d r |
      r d' d |
      d1 d2 |
      r d d |
      d d e |
      c1. |
      h |
      \time 4/4
      R1 |
      \time 4/2
      R\breve |
      \time 4/4
      R1*2 |
      r8 e d c h4 h8 cis |
      a2 r8 a g fis |
      e4 e8 fis d2 |
      r8 d' c h a4 a8 h |
      g2 r |
      r8 g c16 d e f g4 f8. g16 |
      e4 e8 f d4 d8 e |
      c2 r |
      r8 e, a16 h c d e4 d8 e |
      c4 c8 d h4 h8 c |
      a4 a2 gis4 |
      a2 r |
      R1*9 |
      r8 e' cis a d2 |
      r8 d h g c2 |
      r r8 c h c |
      a4 h8 c h4. a8 |
      a2 r8 a g a |
      fis4 fis r8 d' c d |
      h4 h r8 f' e f |
      e4 d8 e d4. c8 |
      c e d e c4 c |
      r8 d c d h4 h8 e |
      a,4. g8 g2 |
      R1 |
      r4 h8. a16 cis4 cis |
      R1*7 |
      \time 3/2
      R1.*16 |
      d2 c2. d4 |
      h1. |
      e2 d2. e4 |
      cis1. |
      r2 fis fis |
      e2. fis4 e2 |
      d d d |
      d1 cis2 |
      d h\melisma c\melismaEnd |
      c h\melisma c\melismaEnd |
      c dis\melisma e\melismaEnd |
      e dis\melisma e\melismaEnd |
      e1. |
      R1. |
      d2 c2. d4 |
      h1. |
      r2 g' g |
      f2. g4 f2 |
      e e d |
      d1 d2 |
      e d\melisma e\melismaEnd |
      e d\melisma e\melismaEnd |
      e c c |
      h2. c4 h2 |
      a a a |
      a gis\melisma a\melismaEnd |
      a1 r2 |
      R1. |
      r2 a1 |
      a2 gis\melisma a\melismaEnd |
      a4\melisma h a g fis e |
      fis e fis g a fis |
      g1\melismaEnd r2 |
      r d' d |
      c2. d4 c2 |
      h h a |
      a a\melisma h\melismaEnd |
      g1.~ |
      g |
      r2 a\melisma h\melismaEnd |
      h a\melisma h\melismaEnd |
      g a\melisma h\melismaEnd |
      h a\melisma h\melismaEnd |
      \time 4/4
      g r |
      r4 e'8 e d4. e16 d |
      c[\melisma d e d] c[ h a g] f[ a h c] d8[ c16 d] |
      h8[ c16 d] e8[ d16 e] cis4\melismaEnd cis8 d |
      d4 cis8\melisma d\melismaEnd d2 |
      r2 r4 d8 d |
      c4. d16 c h[\melisma c d c] h[ a g f] |
      e8[ f16 g] a8[g16 a] fis8[ g16 a] h8[ a16 h] |
      gis4\melismaEnd gis8 a a4 gis8\melisma a\melismaEnd |
      a2 r |
      r4 d8 d c4. d16 c |
      h[\melisma c d c] h[ a g f] e4~ e16[ d e f] |
      g[ a h c] d[ c h a] g8[ g'16 f] e[ d c h] |
      a2\melismaEnd a4 h |
      a2. a4 |
      g1 |
    }

    \bar "|."
  }

}
staffBasso = \new Staff  {
  \set Staff.instrumentName="Basso"
  \set Staff.midiInstrument="harpsichord"
  \key c \major
  \clef bass
  \relative c {
    g\breve |
    c1 a |
    \time 4/4 a2 e' |
    a g |
    \time 4/2
    g, h d1 |
    b a |
    \time 4/4
    a'4. g8 f4. e8 |
    f8 e d4 c2~ |
    \time 4/2
    c e f1 |
    \time 4/4
    e2 f |
    e1 |
    cis2 d |
    fis g |
    g,4. a8 h2 |
    c4 g' e g |
    c, c'8 h a4 gis |
    a d, e c |
    d e a, a'8 g |
    fis4. e8 d4 e |
    fis2 g4 c, |
    d g, g'2~ |
    \time 4/2
    g fis e a~ |
    a h c4 e, f4. g8 |
    a2 h c1 |
    \time 3/2 |
    c,1. d |
    g a |
    d, e |
    a,2. h4 c d e1. |
    f2 g1 c,2 f1 |
    g2 a1 d,1. |
    e a, |
    h e1 h2 |
    c d1 g, h2 |
    c d1 g,1. |
    \time 4/2
    h1~ h2 c |
    e a,1 b2 |
    g\breve |
    c4 e f d g e a2 |
    \time 4/4
    a2 h4 g |
    a fis g e |
    \time 4/2
    c2 d g,1~ |
    g~ g~ |
    \time 4/4
    g2 e' |
    \time 4/2
    d2 fis g4 e f d |
    \time 4/4
    e a f g |
    e f d8 e16 f g4 |
    \time 3/2
    g,1.~ |
    g |
    d'1 e2 |
    fis1. |
    g |
    d1 e2 |
    fis1. |
    g |
    fis |
    g~ |
    g1 fis2 |
    g1. |
    \time 4/4
    g4 h, c d |
    \time 4/2
    fis2 g e a |
    \time 4/4
    g c, |
    f1 |
    e4 f d e |
    a,4. h8 cis4 d |
    g, a d4. e8 |
    fis4 g c, d |
    g, g' fis2 |
    g4 a h2 |
    c~ c4 h |
    c a gis2 |
    a gis |
    a4 fis g e |
    f d e2 |
    a,4. h8 cis2 |
    d4. e8 fis2 |
    g gis |
    a4. g8 fis2 |
    g c, |
    d g |
    a h |
    e,4. d8 c2 |
    f4. e8 d2 |
    e a,4 a' |
    gis a f d |
    g2 e4 c |
    r8 c' h c a4 g |
    f d e2 |
    a,8 a' g a fis4 e |
    d8 d c d h4 a |
    g8 g' f g e4 d |
    c f g2 |
    c,8 c' h c a a g a |
    fis2 g4. c,8 |
    d2 g, |
    g' e |
    e a, |
    a' gis |
    a1 |
    h2 e,4. d8 |
    cis1 |
    d2 fis |
    g4 c, d2 |
    g,1 |
    \time 3/2
    fis'1. |
    g |
    e |
    a, |
    h |
    c1 d2 |
    e1. |
    a,1. |
    h |
    e1 d2 |
    cis1. |
    d |
    e1 fis2 |
    g c,1 |
    d1. |
    g,1 g'2 |
    fis1. |
    g |
    c, |
    a |
    d |
    e |
    fis1 g2 |
    a1. |
    d, |
    e |
    a, |
    b |
    e1 d2 |
    cis1. |
    d |
    g, |
    c |
    d |
    e1 f2 |
    g1. |
    c,1 f2 |
    g1. |
    c, |
    d1 e2 |
    f1 d2 |
    e1. |
    a1 g2 |
    fis1. |
    gis2 a1 |
    e1. |
    a, |
    d |
    e1 fis2 |
    g1. |
    a |
    g1 c,2 |
    d1. |
    g2. a4 g f |
    e2. f4 e d |
    c1. |
    d |
    g,2 c1 |
    d1. |
    \time 4/4
    g,4 g'8 f e4 d |
    c2 d |
    e f |
    g a4. fis8 |
    g4 a d,2 |
    e4 fis g2 |
    a g |
    c,4 a d h |
    e4. a,8 e'2 |
    a,2 h4 cis |
    d2 e4 fis |
    g g, a2 |
    h c |
    d d4 h |
    d1 |
    g, |
    \bar "|."
  }

}


\score {
  <<
    \staffSoprano
    \context Lyrics = "lmelodySop" \lyricmode  { \lyricsto "melodySop" \verseS }

    \staffTenor
    \context Lyrics = "lmelodyTen" \lyricmode  { \lyricsto "melodyTen" \verseT }

    \staffBasso
  >>

  \midi {
  }

  \layout  {
  }
}

\paper {
}
