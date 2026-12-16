right = \relative c'
{
  \tupletSpan 4
  \key e \major
  \tuplet 3/2 {gis8 e' b gis' e b b' gis e e' b gis} |
  \override TupletNumber.transparent = ##t
  \override TupletBracket.transparent = ##t
  \tuplet 3/2 {b gis e gis e b a' fis b, fis' dis b} |
  \repeat unfold 2 { \tuplet 3/2 {gis e' b gis' e b} } |
  \repeat unfold 2 { \tuplet 3/2 {a fis' b, a' fis b,} } |
  \repeat unfold 2 { \tuplet 3/2 {fis dis' b fis' dis b} } |
  \repeat unfold 2 { \tuplet 3/2 {gis e' b gis' e b} } |
  \repeat unfold 4 { \tuplet 3/2 {gis dis' b gis' dis b} } |
  \repeat unfold 2 { \tuplet 3/2 {fisis dis' ais fisis' dis ais} } |
  \repeat unfold 2 { \tuplet 3/2 {fis dis' b fis' dis b} } |
  \repeat unfold 2
  {
    \tuplet 3/2 {gis b e d e d cis a' e cis e a,} |
    \tuplet 3/2 {gis e' b gis' e b gis e' b cis fis e} |
    \tuplet 3/2 {b e b gis' e b a dis a fis' dis a} |
  }
  \tuplet 3/2 {gis e' b gis' e b e gis b gis e b} |
  \tuplet 3/2 {gis e' b gis' e b a dis b fis' dis b} |
  \repeat unfold 4 { \tuplet 3/2 {gis e' b gis' e b} } |
  \tuplet 3/2 {a e' cis a' e cis gis e' b gis' e b} |
  <<
    {a'2( gis4) r}
    \\
    {
      \tupletSpan 4
      \override TupletNumber.transparent = ##t
      \override TupletBracket.transparent = ##t
      \tuplet 3/2 {r8 a, b fis' b, a r gis b e gis b,}
    }
  >> |
  \tuplet 3/2 {gis8 e' b gis' e b a dis b fis' dis b} |
  \repeat unfold 4 { \tuplet 3/2 {gis e' b gis' e b} } |
  \tuplet 3/2 {fis e' cis fis e cis fis, dis' b fis' dis b} |
  <<
    {\voiceOne e2(}
    \new Voice
    {
      \tupletSpan 4
      \override TupletNumber.transparent = ##t
      \override TupletBracket.transparent = ##t
      \voiceTwo \tuplet 3/2 {r8 fis, ais cis ais fis}
    }
  >> \oneVoice \tuplet 3/2 {dis') fis, b dis b fis'} |
  \repeat unfold 2
  {
    \tuplet 3/2 {b,8 b'[ b,]} \repeat unfold 7 {\tuplet 3/2 {r b' b,}} |
    \tuplet 3/2 {r g'( a b b, b' b, b' b, b' b, b')} |
  }
  \repeat unfold 4 { \tuplet 3/2 {r8 <d, g b> b} } |
  <b g' b>8 <a fis' a> <b g' b> <c a' c> \tuplet 3/2 {<d b' d>8 g d r <g dis'> dis} |
  \tuplet 3/2 {r <g e'> e r <a e'> e r <a c d> d, r <a' c d> d,} |
  \repeat unfold 4 { \tuplet 3/2 {r <fis a b> b,} } |
  \tuplet 3/2 {r <e gis> b r <e gis> b r <e a> cis r <fis a> cis} |
  \tuplet 3/2 {r <fis a> b, r <e gis> b r <e gis> b r <dis fis> b} |
  r2 r4 b'4( |
  <gis gis'>2.)( <fis fis'>8 <e e'> |
  <fis fis'>2.) r4 |
  \repeat unfold 2 { \tuplet 3/2 {fis,8 dis' b fis' dis b} } |
  \repeat unfold 2 { \tuplet 3/2 {gis e' b gis' e b} } |
  \repeat unfold 4 { \tuplet 3/2 {gis dis' b gis' dis b} } |
  \repeat unfold 2 { \tuplet 3/2 {fisis dis' ais fisis' dis ais} } |
  \repeat unfold 2 { \tuplet 3/2 {fis dis' b fis' dis b} } |
  \tuplet 3/2 {e, cis' gis e' cis gis fis cis' a fis' cis a} |
  \tuplet 3/2 {gis e' cis gis' e cis gis fis' bis, gis' fis b,} |
  \tuplet 3/2 {cis \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
  \tuplet 3/2 {r \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
  \tuplet 3/2 {r \repeat unfold 2 <cis e gis> \repeat unfold 3 <e gis cis> \repeat unfold 3 <e gis e'> \repeat unfold 3 <fis a dis>} |
  \tuplet 3/2 {r \repeat unfold 5 <e gis cis> r \repeat unfold 5 <dis gis bis>} |
  \tuplet 3/2 {r \repeat unfold 11 <a' cis dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <fis cis' dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {<gis cis e> cis,( e gis e cis) r cis( fis a fis cis)} |
  \tuplet 3/2 {r b e gis e b r b dis fis dis b} |
  \tuplet 3/2 {r gis dis' \repeat unfold 3 {fis dis gis,}} |
  \tuplet 3/2 {r gis cis eis cis gis r ais dis fis dis ais} |
  \tuplet 3/2 {r gis cis eis cis gis r fis bis dis bis fis} |
  \tuplet 3/2 {r eis gis cis gis eis eis' cis gis gis' eis cis} |
  \repeat unfold 2
  {
    \tuplet 3/2 {r \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
  }
  \tuplet 3/2 {r \repeat unfold 2 <cis e gis> \repeat unfold 3 <e gis cis> \repeat unfold 3 <e gis e'> \repeat unfold 3 <fis a dis>} |
  \tuplet 3/2 {r \repeat unfold 5 <e gis cis> r \repeat unfold 5 <dis gis bis>} |
  \tuplet 3/2 {r \repeat unfold 11 <a' cis dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <fis cis' dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {<gis cis e> e( cis cis' gis e) r cis( fis a fis cis)} |
  \tuplet 3/2 {r b e gis e b r a dis fis dis a} |
  \tuplet 3/2 {r gis dis' \repeat unfold 3 {fis dis gis,}} |
  \tuplet 3/2 {\repeat unfold 2 {r gis cis eis cis gis}} |
  \tuplet 3/2 {r gis cis eis cis gis r fis bis dis bis fis} |
  r2 r4 gis'4 |
  <cis, cis'>2.( <dis dis'>8 <e e'> |
  <dis dis'>2.) r4 |
  \clef bass
  \tuplet 3/2 {fis,8 bis gis dis' bis gis fis bis gis dis' bis gis} |
  \tuplet 3/2 {e cis' gis e' cis gis e cis' gis e' cis gis} |
  \tuplet 3/2 {e d' b e d b \clef treble cis a' e cis e a,} |
  \tuplet 3/2 {gis e' b gis' e b gis e' b cis fis e} |
  \tuplet 3/2 {b e b gis' e b a dis a fis' dis a} |
  \tuplet 3/2 {gis b e d e d cis a' e cis e a,} |
  \tuplet 3/2 {gis e' b gis' e b gis e' b cis fis e} |
  \tuplet 3/2 {b e b gis' e b a dis a fis' dis a} |
  \tuplet 3/2 {gis e' b gis' e b e gis b gis e b} |
  \tuplet 3/2 {gis e' b gis' e b a dis b fis' dis b} |
  \repeat unfold 4 { \tuplet 3/2 {gis e' b gis' e b} } |
  \tuplet 3/2 {a e' cis a' e cis gis e' b gis' e b} |
  <<
    {\voiceOne a'2(}
    \new Voice
    {
      \voiceTwo
      \tupletSpan 4
      \override TupletNumber.transparent = ##t
      \override TupletBracket.transparent = ##t
      \tuplet 3/2 {r8 a, b fis' b, a}
    }
  >> \oneVoice \tuplet 3/2 {gis') gis, b e b gis} |
  \tuplet 3/2 {gis e' b gis' e b a dis b fis' dis b} |
  \repeat unfold 4 { \tuplet 3/2 {gis e' b gis' e b} } |
  \tuplet 3/2 {fis e' cis fis e cis fis, dis' b fis' dis b} |
  \clef bass
  <<
    {\voiceOne e2(}
    \new Voice
    {
      \voiceTwo
      \tupletSpan 4
      \override TupletNumber.transparent = ##t
      \override TupletBracket.transparent = ##t
      \tuplet 3/2 {r8 fis, ais cis ais fis}
    }
  >> \oneVoice \tuplet 3/2 {dis') fis, b dis b fis} |
  \tuplet 3/2 {dis b' fis dis' b fis fis dis' b fis' dis b} |
  \tuplet 3/2 {ais e' cis fis e cis fis, dis' b fis' dis b} |
  <<
    {\voiceOne e2(}
    \new Voice
    {
      \voiceTwo
      \tupletSpan 4
      \override TupletNumber.transparent = ##t
      \override TupletBracket.transparent = ##t
      \tuplet 3/2 {r8 fis, ais cis ais fis}
    }
  >> \oneVoice \tuplet 3/2 {dis') fis, b \clef treble dis b fis'} |
  \repeat unfold 2
  {
    \tuplet 3/2 {b,8 b'[ b,]} \repeat unfold 7 {\tuplet 3/2 {r b' b,}} |
    \tuplet 3/2 {r g'( a b b, b' b, b' b, b' b, b')} |
  }
  \repeat unfold 4 { \tuplet 3/2 {r8 <d, g b> b} } |
  <b g' b>8 <a fis' a> <b g' b> <c a' c> \tuplet 3/2 {<d b' d>8 g d r <g dis'> dis} |
  \tuplet 3/2 {r <g e'> e r <a e'> e r <a c d> d, r <a' c d> d,} |
  \tuplet 3/2 {\repeat unfold 2 {r <g b d> d} \repeat unfold 2 {r <g c e> e}} |
  \tuplet 3/2 {\repeat unfold 2 {r <g b d> d} \repeat unfold 2 {r <a' c d> d,}} |
  \tuplet 3/2 {r <g b d> d r <g b> d \repeat unfold 4 {r <d g> b} r <dis a'> b r <e g> b} |
  \repeat unfold 3 {\tuplet 3/2 {r b fis' a fis b,}} \tuplet 3/2 {r cis fis a fis cis} |
  \repeat unfold 2 {\tuplet 3/2 {r gis dis' fis dis gis,}} |
  \tuplet 3/2 {r gis cis e cis gis r a dis fis dis a} |
  \tuplet 3/2 {r gis cis e cis gis r fis bis dis bis fis} |
  \tuplet 3/2 {<cis' gis e> \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
  \tuplet 3/2 {r \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
  \tuplet 3/2 {r \repeat unfold 2 <cis e gis> \repeat unfold 3 <e gis cis> \repeat unfold 3 <e gis e'> \repeat unfold 3 <fis a dis>} |
  \tuplet 3/2 {r \repeat unfold 5 <e gis cis> r \repeat unfold 5 <dis gis bis>} |
  \tuplet 3/2 {r \repeat unfold 11 <a' cis dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <fis cis' dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {\repeat unfold 3 <gis b e> \repeat unfold 3 <gis bis e> \repeat unfold 3 <gis cis e> \repeat unfold 3 <a c fis>} |
  \tuplet 3/2 {\repeat unfold 6 <gis b e> \repeat unfold 6 <fis b dis>} |
  \tuplet 3/2 {\repeat unfold 12 <gis dis' fis>} |
  \tuplet 3/2 {\repeat unfold 3 <gis cis eis> \repeat unfold 3 <b cis gis'> \repeat unfold 3 <ais cis gis'> \repeat unfold 3 <a cis fis>} |
  \tuplet 3/2 {\repeat unfold 3 <gis cis eis> \repeat unfold 3 <gis cis e> \repeat unfold 3 <fis gis cis dis> \repeat unfold 3 <fis gis bis dis>} |
  \tuplet 3/2 {\repeat unfold 3 <e gis cis> \repeat unfold 3 <fis a cis> \repeat unfold 3 <e gis cis> \repeat unfold 3 <dis fis gis bis>} |
  \tuplet 3/2 {<cis e gis cis> \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
  \tuplet 3/2 {r \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
  \tuplet 3/2 {r \repeat unfold 2 <cis e gis> \repeat unfold 3 <e gis cis> \repeat unfold 3 <e gis e'> \repeat unfold 3 <fis a dis>} |
  \tuplet 3/2 {r \repeat unfold 5 <e gis cis> r \repeat unfold 5 <dis gis bis>} |
  \tuplet 3/2 {r \repeat unfold 11 <a' cis dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <fis cis' dis>} |
  \tuplet 3/2 {r \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {\repeat unfold 3 <gis b e> \repeat unfold 3 <gis bis e> \repeat unfold 3 <gis cis e> \repeat unfold 3 <a c fis>} |
  \tuplet 3/2 {\repeat unfold 6 <gis b e> \repeat unfold 6 <fis b dis>} |
  \tuplet 3/2 {\repeat unfold 12 <gis dis' fis>} |
  \tuplet 3/2 {\repeat unfold 3 <gis cis eis> \repeat unfold 3 <b cis gis'> \repeat unfold 3 <ais cis gis'> \repeat unfold 3 <a cis fis>} |
  \tuplet 3/2 {\repeat unfold 3 <gis cis eis> \repeat unfold 3 <gis cis e> \repeat unfold 3 <fis gis cis dis> \repeat unfold 3 <fis gis bis dis>} |
  \tuplet 3/2 {\repeat unfold 3 <e gis cis> \repeat unfold 3 <fis a cis> \repeat unfold 3 <e gis cis> \repeat unfold 3 <dis fis gis bis>} |
  <<
    {\voiceOne cis'1 | dis}
    \new Voice
    {
      \voiceTwo
      \tupletSpan 4
      \override TupletNumber.transparent = ##t
      \override TupletBracket.transparent = ##t
      \tuplet 3/2 {r8 \repeat unfold 11 <e, gis>} |
      \tuplet 3/2 {r \repeat unfold 5 <dis gis> \repeat unfold 3 <dis a'> \repeat unfold 3 <dis gis>}
    }
  >> \oneVoice |
  \tuplet 3/2 {r \repeat unfold 5 <gis, bis> \repeat unfold 3 <gis dis'> \repeat unfold 3 <gis bis>} |
  \tuplet 3/2 {r \repeat unfold 5 <gis cis> \repeat unfold 3 <a cis> \repeat unfold 3 <gis cis>} |
  \tuplet 3/2 {r \repeat unfold 5 <d' e b'> \repeat unfold 3 <cis e b'> \repeat unfold 3 <cis e a>} |
  \tuplet 3/2 {r \repeat unfold 8 <b e gis> \repeat unfold 3 <cis e fis>} |
  \tuplet 3/2 {r \repeat unfold 5 <b e gis> r \repeat unfold 5 <b dis fis>} |
  \tuplet 3/2 {b' b, e d e d cis a' e cis e a,} |
  \tuplet 3/2 {gis e' b gis' e b gis e' b cis fis e} |
  \tuplet 3/2 {b e b gis' e b a dis a fis' dis a} |
  \tuplet 3/2 {gis e' b gis' e b b' gis e gis e b} |
  \tuplet 3/2 {gis e' b gis' e b a dis b fis' dis b} |
  \repeat unfold 4 {\tuplet 3/2 {gis e' b gis' e b}} |
  \tuplet 3/2 {a e' cis a' e cis gis e' b gis' e b} |
  <<
    {\voiceOne a'2(}
    \new Voice
    {
      \voiceTwo
      \tupletSpan 4
      \override TupletNumber.transparent = ##t
      \override TupletBracket.transparent = ##t
      \tuplet 3/2 {r8 a, b fis' b, a}
    }
  >> \oneVoice \tuplet 3/2 {gis') gis, b e gis b,} |
  \tuplet 3/2 {gis e' b gis' e b a dis b fis' dis b} |
  \repeat unfold 4 {\tuplet 3/2 {gis e' b gis' e b}} |
  \tuplet 3/2 {fis e' cis fis e cis fis, dis' b fis' dis b} |
  <<
    {\voiceOne e2(}
    \new Voice
    {
      \tupletSpan 4
      \override TupletNumber.transparent = ##t
      \override TupletBracket.transparent = ##t
      \voiceTwo \tuplet 3/2 {r8 fis, ais cis ais fis}
    }
  >> \oneVoice \tuplet 3/2 {dis') fis, b dis b fis'} |
  \repeat unfold 2
  {
    \tuplet 3/2 {b,8 b'[ b,]} \repeat unfold 7 {\tuplet 3/2 {r b' b,}} |
    \tuplet 3/2 {r gis'( a b b, b' b, b' b, b' b, b')} |
  }
  \repeat unfold 4 {\tuplet 3/2 {r <d, g b> b}} |
  <b g' b>8 <a fis' a> <b gis' b> <c a' c> \tuplet 3/2 {<d b' d>8 g d r <g dis'> dis} |
  \tuplet 3/2 {r <g e'> e r <a e'> e r <a c d> d, r <a' c d> d,} |
  \tuplet 3/2 {\repeat unfold 3 {r <fis a b> b,} r <fis' a> b,} |
  \tuplet 3/2 {r <e gis> b r <e gis> b r <e a> cis r <fis a> cis} |
  \tuplet 3/2 {r <fis a> b, r <e gis> b r <e gis> b r <dis fis> b} |
  \tuplet 3/2 {r gis b e gis a b gis e b' gis e} |
  \tuplet 3/2 {e' cis e, dis' b e, cis' a e b' gis e} |
  \tuplet 3/2 {b'( gis b, a' fis b, a' fis b, b' gis cis)} |
  \tuplet 3/2 {b gis b, a' fis b, gis' e b fis' dis b} |
  \tuplet 3/2 {fis' dis b gis' e b} r2 |
  e'2.( fis8 gis) |
  b,2. b4 |
  b2.( cis8 dis) |
  dis4( e) \tuplet 3/2 {b8 gis e b' gis e} |
  \tuplet 3/2 {e' cis e, dis' b e, cis' a e b' gis e} |
  \tuplet 3/2 {b' gis b, a' fis b, a' fis b, b' b, cis'} |
  \tuplet 3/2 {b gis b, a' fis b, gis' e b fis' dis b} |
  \tuplet 3/2 {fis' dis b gis' e b cis e a cis e a,} |
  \tuplet 3/2 {gis b e gis b e, dis fis gis a fis dis} |
  \tuplet 3/2 {fis a, fis e' gis, e cis e a cis e a,} |
  \tuplet 3/2 {gis b e gis b e, dis fis gis a fis dis} |
  \tuplet 3/2 {fis a, fis e' gis, e e a cis e a cis} |
  <b, e gis b>2 \tuplet 3/2 {r8 e, gis b e gis} |
  \tuplet 3/2 {b gis b, a' fis b, gis' e b fis' dis b} |
  \tuplet 3/2 {e b gis b e gis b b, b' b, b' b,} |
  \tuplet 3/2 {b'( ais a gis e cis b cis b cis b cis)} |
  \tuplet 3/2 {b( cis dis e gis gis)} <a, dis a'>4-.( <a dis a'>-.) |
  <a dis a'>1~ |
  <a dis a'>4 <a dis a'>-.(  <a dis a'>-.  <a dis a'>-.) |
  <a dis a'>1( |
  <gis e' gis>4) r <b, fis'>2( |
  <gis e'>-.)( <gis e'>-.) |
  <gis e'>1\fermata |
}

left = \relative c
{
  \override TupletNumber.transparent = ##t
  \override TupletBracket.transparent = ##t
  \tupletSpan 4
  \clef bass
  \key e \major
  <e e,>2. <gis~ e'>4 |
  <gis b>
  <<
    \new Voice {\voiceOne <e gis> <fis a>}
    \new Voice {\voiceTwo b,2}
  >> <fis' b,>4 \oneVoice |
  <e e,>1 |
  <dis dis,> |
  <b b,> |
  <e e,> |
  <dis dis,>~ |
  \repeat unfold 4 <dis dis,>4 |
  <dis dis,>1 |
  <b b,> |
  <e e,>4( gis, a2) |
  b2. <ais ais,>4( |
  <b b,>1) |
  <e e,>4( gis, a2) |
  b2. <ais ais,>4( |
  <b b,>1) |
  \repeat unfold 5 <e e,> |
  <b b,>2( e,4) r |
  \repeat unfold 3 <e e'>1 |
  \repeat unfold 2 {fis2( b4) r} |
  \repeat unfold 2
  {
    <b b,>8 r \repeat unfold 7 {b r} |
    <b g' b>4 <b fis' a>8 <b e g> <b dis fis>2 |
  }
  \repeat unfold 4 <b d g>4 |
  <b d g>8 <c d fis> <b d g> <a d g> <g d' g>4 <b b,> |
  <c c,>4 <c c,> <d d,> <d d,> |
  <dis dis,> dis dis b8 dis |
  e4 <e e,> <a, a,> <a a,> |
  \repeat unfold 4 <b b,>4 |
  \repeat unfold 4
  {
    \tuplet 3/2 {e8 gis b e b gis}
  } |
  \repeat unfold 2
  {
    \tuplet 3/2 {dis8 a' b fis' b, a}
  } |
  <b, b,>1 |
  e2~ e8( b gis e) |
  <dis dis'>1~ |
  \repeat unfold 4 <dis dis'>4 |
  <dis dis'>1( |
  <bis bis'>) |
  <cis cis'>2 <fis fis,>4( <a a,>) |
  <gis gis,>1 |
  \repeat unfold 2
  {
    \tuplet 3/2 {<cis cis,>8 \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
  }
  \tuplet 3/2 {<cis cis,> \repeat unfold 8 <cis e gis> \repeat unfold 3 <fis a>} |
  \repeat unfold 2
  {
    \tuplet 3/2 {gis, \repeat unfold 5 gis'}
  } |
  \tuplet 3/2 {<fis fis,> \repeat unfold 11 <fis a cis dis>} |
  \tuplet 3/2 {<gis gis,> \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {a, \repeat unfold 11 <a' cis dis>} |
  \tuplet 3/2 {gis, \repeat unfold 11 <gis' dis' fis>} |
  cis,4 r a r |
  b r b r |
  bis1 |
  cis4 r fis, r |
  gis r gis r |
  <cis cis,>2 r |
  \repeat unfold 2
  {
    \tuplet 3/2 {<cis cis,>8 \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
  }
  \tuplet 3/2 {<cis cis,> \repeat unfold 8 <cis e gis> \repeat unfold 3 <fis a>} |
  \repeat unfold 2
  {
    \tuplet 3/2 {gis, \repeat unfold 5 gis'}
  } |
  \tuplet 3/2 {<fis fis,> \repeat unfold 11 <fis a cis dis>} |
  \tuplet 3/2 {<gis gis,> \repeat unfold 11 <gis bis dis>} |
  \tuplet 3/2 {a, \repeat unfold 11 <a' cis dis>} |
  \tuplet 3/2 {gis, \repeat unfold 11 <gis' dis' fis>} |
  cis,4 r a r |
  b r b r |
  bis1 |
  cis4 r fis, r |
  gis r gis r |
  \repeat unfold 2
  {
    <<
      {
        \tupletSpan 4
        \override TupletNumber.transparent = ##t
        \override TupletBracket.transparent = ##t
        \tuplet 3/2 {r8 eis' gis cis gis eis}
      }
      \\
      {cis2}
    >>
  }
  \repeat unfold 2 {\tuplet 3/2 {cis8 e gis cis gis e}} |
  \repeat unfold 2 {\tuplet 3/2 {bis fis' gis dis' gis, fis}} |
  <gis, gis,>1 |
  <cis cis,>1 |
  gis2( a |
  b2.) <ais ais,>4( |
  <b b,>1) |
  <e, e'>4( gis a2) |
  b2. <ais ais,>4( |
  <b b,>1)( |
  e,2.) r4 |
  \repeat unfold 4 <e e'>1 |
  <b b'>2( <e e'>4) r |
  \repeat unfold 3 <e e'>1 |
  \repeat unfold 2 {fis2( b4) r} |
  r4 b2( dis4) |
  \repeat unfold 2 {fis,2( b4) r} |
  \repeat unfold 2
  {
    <b b,>8 r \repeat unfold 7 {b r} |
    <b g' b>4 <b fis' a>8 <b e g> <b dis fis>2 |
  }
  \repeat unfold 4 {<b d g>8 r} |
  <b d g> <c d fis> <b d g> <a d g> <g d' g>4 <b b,> |
  \repeat unfold 2 <c c,> \repeat unfold 2 <d d,> |
  \repeat unfold 2 <g, g,> \repeat unfold 2 <c c,> |
  \repeat unfold 4 <d d,> |
  <g, g,> g g g |
  g8 r g r fis r e r |
  dis4 r dis' r |
  dis r cis r |
  bis r bis r |
  cis r fis, r |
  gis r gis r |
  \repeat unfold 2
  {
    \repeat unfold 2
    {
      \tuplet 3/2 {<cis cis,>8 \repeat unfold 8 <cis e gis> \repeat unfold 3 <cis fis a>} |
    }
    \tuplet 3/2 {<cis cis,> \repeat unfold 8 <cis e gis> \repeat unfold 3 <fis a>} |
    \repeat unfold 2
    {
      \tuplet 3/2 {gis, \repeat unfold 5 gis'}
    } |
    \tuplet 3/2 {fis, \repeat unfold 11 <fis' a cis dis>} |
    \tuplet 3/2 {gis, \repeat unfold 11 <gis' bis dis>} |
    \tuplet 3/2 {a, \repeat unfold 11 <a' cis dis>} |
    \tuplet 3/2 {gis, \repeat unfold 11 <gis' dis' fis>} |
    \tuplet 3/2 {\repeat unfold 3 <gis b e> \repeat unfold 3 <gis bis e> \repeat unfold 3 <gis cis e> \repeat unfold 3 <a c fis>} |
    \tuplet 3/2 {\repeat unfold 6 <gis b e> \repeat unfold 6 <fis b dis>} |
    \tuplet 3/2 {\repeat unfold 12 <gis dis' fis>} |
    \tuplet 3/2 {\repeat unfold 3 <cis eis> \repeat unfold 3 <b cis gis'> \repeat unfold 3 <ais cis gis'> \repeat unfold 3 <a cis fis>} |
    \tuplet 3/2 {\repeat unfold 3 <gis cis eis> \repeat unfold 3 <gis cis e> \repeat unfold 3 <gis cis dis> \repeat unfold 3 <gis bis dis>} |
    \tuplet 3/2 {\repeat unfold 3 <e gis cis> \repeat unfold 3 <fis a cis> \repeat unfold 3 <e gis cis> \repeat unfold 3 <dis fis gis bis>} |
  }
  \tuplet 3/2 {<cis cis,> \repeat unfold 5 <cis e gis cis> \repeat unfold 3 <e gis cis> \repeat unfold 3 <cis e gis cis>} |
  \tuplet 3/2 {<gis gis,> \repeat unfold 5 <gis' bis> \repeat unfold 3 <a bis> \repeat unfold 3 <gis bis>} |
  \tuplet 3/2 {gis,, \repeat unfold 5 <gis' bis dis> \repeat unfold 3 <gis dis' fis> \repeat unfold 3 <gis bis fis'>} |
  \tuplet 3/2 {cis, \repeat unfold 5 <cis' e> \repeat unfold 3 <a cis e> \repeat unfold 3 <gis cis e>} |
  gis2 a |
  b2. <ais ais,>4( |
  <b b,>2) b4 a |
  gis2( a) |
  b2. ais4( |
  b1) |
  e, |
  \repeat unfold 4 <e e'> |
  <b b'>2( e4) r |
  \repeat unfold 3 <e e'>1 |
  \repeat unfold 2 {fis2( b4) r} |
  \repeat unfold 2
  {
    <b b,>8 r \repeat unfold 7 {b r} |
    <b gis' b>4 <b fis' a>8 <b e gis> <b dis fis>2 |
  }
  \repeat unfold 4 {<b d g>8 r} |
  <b d g> <c d fis> <b d g> <a d g> <g d' g>4 <b b,> |
  <c c,> <c c,> <d d,> <d d,> |
  <dis dis,> <dis dis,> <dis dis,> b8( dis) |
  e4 <e e,> <a, a,> <a a,> |
  <b b,> b b b |
  e,2 <e' gis b>4-.( <e gis b>-.) |
  <<
    {
      <cis' e>4( <b dis> <a cis> <gis b>) |
      <gis b>( <fis a>) <fis a>( <gis b>8 <a cis>) |
      <gis b>4( <fis a> <e gis> fis) |
      <fis b,>( <e gis,>)
    }
    \\
    {
      e1 |
      b2 r |
      b2. b4 |
      e,2
    }
  >> \tuplet 3/2 {\repeat unfold 2 {e'8 gis b}} |
  \tuplet 3/2 {e, cis' e e, b' dis e, a cis e, gis b} |
  \tuplet 3/2 {b, gis' b b, fis' a b, fis' a} <gis b> <a cis> |
  \tuplet 3/2 {b,8 gis' b b, fis' a b, e gis b, dis fis} |
  \tuplet 3/2 {e, b' fis' e, b' e} <e gis>4 <e gis> |
  <e cis'> <e b'> <e a> <e gis> |
  <<
    {gis4( fis) fis gis8 a}
    \\
    {b,2 b4 b}
  >> |
  <b gis'> <b fis'> <b e>
  << {b | b( gis)} \\ {b | e,2} >> <a a,>4 r |
  <b b,> r <bis bis,> r |
  <cis cis,> r <a cis e a> r |
  <b e gis b> r << {gis'( a)} \\ {<fis bis,>2} >> |
  << {<fis a>4( <e gis>)} \\ {cis2} >> \tuplet 3/2 {\repeat unfold 6 <a cis e a>8} |
  \tuplet 3/2 {<b e gis b>8 b e gis b gis} b8 r r4 |
  <b, gis' b>4 <b fis' a> <b e gis> <b dis fis> |
  <e, gis e'>2 <e b'>4 <e b'> |
  << {b'4( e)} \\ {e,2} >> <e b'>4 <e b'> |
  <<
    {
      \tupletSpan 4
      \override TupletNumber.transparent = ##t
      \override TupletBracket.transparent = ##t
      b'4( gis) \tuplet 3/2 {b8( c b c b c)} |
      b1~ |
      b4 b \tuplet 3/2 {b8( cis b cis b cis)} |
    }
    \\
    {
      e,2 e4 e |
      e1~ |
      e4 e e e |
    }
  >> |
  <e b'>1~ |
  <e b'>4 r <b' fis'>2( |
  <gis e'>-.)( <gis e'>-.) |
  <gis e'>1\fermata |
}

dynamics =
{
  s4\p\< s s s\> |
  s s\! s s |
  s1*4 |
  s2 s\< |
  s1\f\> |
  s\p |
  s\pp |
  s2\< s\> |
  s1\! |
  s |
  s2\< s\> |
  s1\! |
  s |
  s2 s\p |
  s1*3 |
  s2\> s\! |
  s2\> s\! |
  s1*3 |
  s2\> s\! |
  s2\> s\! |
  s1\fp |
  s2 s4\> s\! |
  s\> s\! s2 |
  s1\fp |
  s2 s4\> s\! |
  s4\> s\! s2 |
  s4 s-\markup{\italic cresc.} s2\< |
  s s\! |
  s1\< |
  s2\f\> s\p |
  s\< s\> |
  s1\! |
  s\p |
  s1*4 |
  s1\< |
  s\> | \noBreak %See lilypond issue #558
  s\! |
  s1*3 |
  s1\mf |
  s1 |
  s2\< s\> | \noBreak %See lilypond issue #558
  s1\! |
  s2 s\< |
  s\> s\! |
  s s\<
  s\> s\! |
  s1\pp |
  s |
  s4\fp\> s s s\! |
  s1*2 |
  s4 s-\markup{\italic cresc.} s2 |
  s1\mf |
  s1 |
  s2\< s\> | \noBreak %See lilypond issue #558
  s1\! |
  s2 s\< |
  s\> s\! |
  s s\< |
  s\> s\! |
  s1\pp |
  s |
  s4\fp\> s s s\! |
  s1\pp |
  s1*6 |
  s2\< s\> |
  s1\! |
  s |
  s2\< s\> |
  s1\! |
  s1 |
  s2 s\p |
  s1*4 |
  s2\> s\! |
  s1*3 |
  s2\> s\! |
  s2\> s\! |
  s1 |
  s2\> s\! |
  s1 |
  s1\fp |
  s4 s s\> s\! |
  s\> s\! s2 |
  s1\fp |
  s4 s s\> s\! |
  s\> s\! s2 |
  s2 \crescTextCresc s\< |
  s1 |
  s2\f s-\markup{\italic cresc.} |
  s2\ff\> s\! |
  s1 |
  s4\> s s s\! |
  s4 s-\markup{\italic decresc.} s2 |
  s1\p |
  s1*4 |
  s1\mf |
  s |
  s2\< s\> | \noBreak %See lilypond issue #558
  s1\! |
  s2 s\< |
  s\> s\! |
  s1\< |
  s2\> s\! |
  s1\pp |
  s |
  s2\fz\> s |
  s1\p\< |
  s4\f\> s s s\! |
  s4\< s\> s\! s-\markup{\italic decresc.} |
  s1\fp |
  s |
  s2\< s\> | \noBreak %See lilypond issue #558
  s1\! |
  s2 s\< |
  s\> s\! |
  s2 s\< |
  s2\> s\! |
  s1\pp |
  s |
  s2\fz\> s\! |
  s1\p\< |
  s2.\f\> s4\! |
  s4\< s\> s\! s-\markup{\italic decresc.} |
  s1\p |
  s1*6 |
  s1\pp |
  s1*2 |
  s4 s\p s s |
  s1*3 |
  s2\> s\! |
  s1\fp |
  s1*3 |
  s2\> s\! |
  s2\> s\! |
  s1\fp |
  s2 s4\> s\! |
  s2\> s\! |
  s1\fp |
  s2 s4\> s\! |
  s2\> s\! |
  s2 \crescTextCresc s\< |
  s1*2 |
  s2\f\> s\p |
  s s\< |
  s\> s\! |
  s1\p |
  s\pp |
  s1*2 |
  s2 s\pp |
  s1*7 |
  s2 s-\markup{\italic cresc.} |
  s\< s\> | \noBreak %See lilypond issue #558
  s1\! |
  s2 s2\< |
  s\> s\f |
  s1\< |
  s\> | \noBreak %See lilypond issue #558
  s2\! s\p |
  s4 s-\markup{\italic decresc.} s2 |
  s2 s\pp |
  s1 |
  s2\< s\> |
  s1\!-\markup{\italic ritard.} |
  s2 s\pp |
  s1*2 |
}

pedals =
{
}
