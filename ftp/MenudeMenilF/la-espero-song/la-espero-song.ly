\version "2.26.0"

\header {
  title = "La Espero"
  subtitle = "Himno Esperantista"
  poet = "L. L. Zamenhof"

  mutopiacomposer = "MenudeMenilF"
  mutopiapoet = "L. L. Zamenhof (1859-1917)"
  mutopiainstrument = "Voice and Piano"
  date = "1909"
  source = "M. Borkowski, Warsaw, undated (after 1911)"
  style = "Hymn"
  maintainer = "Yiyu Zhou"
  license = "CC0-1.0"
  moreInfo = "The anthem of the Esperanto movement, for voice and piano.  The first stanza of the poem by L. L. Zamenhof is under the notes, and the other two stanzas follow the music."
}

global = {
  \key aes \major
  \time 4/4
  \tempo "Maestoso."
  s1*17 \fine  % 1-17
}

melody = {
  % The source prints no rest for the first two beats
  r2 r4\fermata es'8. es'16 |  % 1
  es'4 c'8 r8 aes'8. es'16 c''8. aes'16 |  % 2
  es''2\( c''4\) es'8. aes'16 |  % 3
  c''4 aes'8 r8 es''8. c''16 c''8. bes'16 |  % 4
  bes'2 aes'8 r8 es'8. es'16 |  % 5
  es'4\( c'8\) r8 aes'8. es'16 c''8. aes'16 |  % 6
  es''2\( c''8\) r8 g'8. c''16 |  % 7
  es''4 c''4 es''8. d''16 c''8. b'16 |  % 8
  d''2\( c''4\) c''8. c''16 |  % 9
  des''4 f'4 g'8 g'8 aes'8 bes'8 |  % 10
  es'2 f'4 f'8. f'16 |  % 11
  g'4 aes'4 bes'8. bes'16 b'8. b'16 |  % 12
  c''2\( des''8\) r8 es'8. es'16 |  % 13
  es'4 c'8 r8 aes'8. es'16 c''8. aes'16 |  % 14
  es''2\( des''8\) r8 des''8. des''16 |  % 15
  c''4 es'4 c''8. bes'16 des''8. g'16 |  % 16
  bes'2\( aes'4\) r4 |  % 17
}

% The source also prints the Polish translation by Leo Belmont, under the
% notes and beside the poem, which this edition leaves out.
esperanto = \lyricmode {
  En la
  mon -- don ve -- nis no -- va
  sen -- to, Tra la
  mon -- do i -- ras for -- ta
  vo -- ko Per flu --
  gi -- loj de fa -- ci -- la
  ven -- to Nun de
  lo -- ko flu -- gu ĝi al
  lo -- ko. Ne al
  gla -- vo san -- gon so -- i --
  fan -- ta Ĝi la
  ho -- man ti -- ras fa -- mi --
  li -- on: Al la
  mond' e -- ter -- ne mi -- li --
  tan -- ta Ĝi pro --
  me -- sas sank -- tan har -- mo --
  ni -- on.
}

upper = {
  <g bes es'>8 \tuplet 3/2 { es'16 es' es' } <es' g'>8 <es' g' bes'>8
  <es' g' bes' des''>4\fermata es'8. es'16 |  % 1
  es'4 c'8 r8 aes'8. es'16 c''8. aes'16 |  % 2
  <es' aes' es''>2 <es' aes' c''>4 es'8. aes'16 |  % 3
  % The source prints no rest on the fourth eighth
  c''4 aes'8 r8 <c'' es''>8. <aes' c''>16 <aes' c''>8. <f' bes'>16 |  % 4
  % The spot under the half note is a blemish of the paper, not a dot
  <des' g' bes'>2 <c' es' aes'>4 es'8. es'16 |  % 5
  es'4 c'8 r8 aes'8. es'16 c''8. aes'16 |  % 6
  <es' aes' es''>2 <es' aes' c''>4 g'8. c''16 |  % 7
  <g' c'' es''>4 <es' g' c''>4
  << { es''8. d''16 c''8. b'16 } \\ { <f' g'>2 } >> |  % 8
  <es' b' d''>2 <es' g' c''>4 c''8. c''16 |  % 9
  <f' bes' des''>4 <des' f'>4 <es' g'>8 <es' g'>8 <f' aes'>8 <g' bes'>8 |  % 10
  <c' es'>2 <des' f'>4 <des' f'>8. <des' f'>16 |  % 11
  <es' g'>4 <f' aes'>4 <f' bes'>8. <f' bes'>16 <f' b'>8. <f' b'>16 |  % 12
  <e' g' c''>2 <es' g' des''>4 es'8. es'16 |  % 13
  es'4 c'8 r8 aes'8. es'16 c''8. aes'16 |  % 14
  <es' c'' es''>2 <des' aes' des''>4 <f' bes' des''>8. <f' bes' des''>16 |  % 15
  <c' aes' c''>4 <c' es'>4
  << { c''8. bes'16 des''8. g'16 } \\ { <des' es'>2 } >> |  % 16
  <des' g' bes'>2 <c' es' aes'>4 r4 |  % 17
}

lower = {
  \clef bass
  <es, es>8 \tuplet 3/2 { es16 es es } <es, es>8 <es, es>8
  <es, es>4\fermata r4 |  % 1
  <aes,, aes,>4 <c es aes>4 <c, c>4 <es aes c'>4 |  % 2
  <aes,, aes,>8 \tuplet 3/2 { <es aes c'>16 <es aes c'> <es aes c'> }
  <c, c>8 <es, es>8 <aes, aes>4 r4 |  % 3
  <aes,, aes,>4 <es aes c'>4 <es c'>8. <aes c'>16 <aes c'>8. des'16 |  % 4
  <es, es>8 <des, des>8 <c, c>8 <bes,, bes,>8 <aes,, aes,>4 r4 |  % 5
  <aes,, aes,>4 <c es aes>4 <c, c>4 <es aes c'>4 |  % 6
  <aes,, aes,>8 \tuplet 3/2 { <es aes c'>16 <es aes c'> <es aes c'> }
  <c, c>8 <es, es>8 <aes, aes>4 g8. c'16 |  % 7
  g,4 <es g c'>4 <g,, g,>2 |  % 8
  % The source prints no key signature in this staff from here to the
  % end of bar 12, but it prints the A of the second eighth without a
  % natural, and naturals before the A and the B that follow it.
  <g,, g,>8 <aes,, aes,>8 <a,, a,>8 <b,, b,>8 <c, c>4 r4 |  % 9
  <bes,, bes,>4 <des f bes>4 <es, es>4 <des des'>4 |  % 10
  aes8 bes8 aes8 es8 <aes, aes>4 bes4 |  % 11
  des'2 <des des'>4 <des des'>4 |  % 12
  <c, c>4 <e, e>8 <g, g>8 <bes,, bes,>4 r4 |  % 13
  <aes,, aes,>4 <c es aes>4 <c, c>4 <es aes c'>4 |  % 14
  <aes,, aes,>8 <c, c>8 <des, des>8 <es, es>8 <f, f>8 r8 <bes,, bes,>4 |  % 15
  <es, es>2 <g, g>2 |  % 16
  <es, es>8 <e, e>8 <f, f>8 <g, g>8 <aes, aes>4 r4 |  % 17
}

\score {
  <<
    \new Staff \with { midiInstrument = "voice oohs" } {
      \new Voice = "melody" << \global \melody >>
    }
    \new Lyrics \lyricsto "melody" \esperanto
    \new PianoStaff <<
      \new Staff << \global \upper >>
      \new Staff << \global \lower >>
    >>
  >>
  \layout { }
}

\score {
  <<
    \new Staff \with { midiInstrument = "voice oohs" } << \global \melody >>
    \new PianoStaff <<
      \new Staff << \global \upper >>
      \new Staff << \global \lower >>
    >>
  >>
  \midi {
    \tempo 4 = 76
  }
}

% The source prints the whole poem on the page before the music, with
% "gh" for "ĝ" and "u" for "ŭ", as was usual where type with diacritics
% was lacking.  The stanzas here have the diacritics, as the words under
% the notes have them.
\markup {
  \fill-line {
    \line {
      "2."
      \column {
        "Sub la sankta signo de l'espero"
        "Kolektiĝas pacaj batalantoj,"
        "Kaj rapide kreskas la afero"
        "Per laboro de la esperantoj."
        "Forte staras muroj de miljaroj"
        "Inter la popoloj dividitaj;"
        "Sed dissaltos la obstinaj baroj"
        "Per la sankta amo disbatitaj."
      }
    }
    \line {
      "3."
      \column {
        "Sur neŭtrala lingva fundamento,"
        "Komprenante unu la alian,"
        "La popoloj faros en konsento"
        "Unu grandan rondon familian."
        "Nia diligenta kolegaro"
        "En laboro paca ne laciĝos,"
        "Ĝis la bela sonĝo de l'homaro"
        "Por eterna ben' efektiviĝos."
      }
    }
  }
}
