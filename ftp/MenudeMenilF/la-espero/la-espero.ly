\version "2.26.0"

\header {
  dedication = "Al Sinjoro Alfred Michaux, prezidanto de l'Grupo Esperantista de Boulogne-sur-mer"
  title = "La Espero"
  subtitle = "Himno Esperantista"
  subsubtitle = "por fortepiano sola"

  mutopiacomposer = "MenudeMenilF"
  mutopiapoet = "L. L. Zamenhof (1859-1917)"
  mutopiainstrument = "Piano"
  date = "1909"
  source = "A. Fjodorov, Moscow, undated (ca. 1920), plate 30"
  style = "March"
  maintainer = "Yiyu Zhou"
  license = "CC0-1.0"
  moreInfo = "The anthem of the Esperanto movement.  The source prints the three stanzas of the poem by L. L. Zamenhof above the music, which is played three times."
}

% The source prints "neutrala" in the first line of the third stanza and
% "sanĝo" in its seventh line; the bass part of the choral edition of the
% same publisher prints "neŭtrala" and "sonĝo".
\markup {
  \fill-line {
    \column {
      "En la mondon venis nova sento,"
      "Tra la mondo iras forta voko;"
      "Per flugiloj de facila vento"
      "Nun de loko flugu ĝi al loko."
      "Ne al glavo sangon soifanta"
      "Ĝi la homan tiras familion:"
      "Al la mond' eterne militanta"
      "Ĝi promesas sanktan harmonion."
    }
    \column {
      "Sub la sankta signo de l'espero"
      "Kolektiĝas pacaj batalantoj,"
      "Kaj rapide kreskas la afero"
      "Per laboro de la esperantoj."
      "Forte staras muroj de miljaroj"
      "Inter la popoloj dividitaj;"
      "Sed dissaltos la obstinaj baroj,"
      "Per la sankta amo disbatitaj."
    }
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

\markup {
  \fill-line {
    \null
    "L. Zamenhof"
  }
}

% The source prints "Movo di milita marŝo"; the bass part of the choral
% edition of the same publisher prints "Movo de milita marŝo".
global = {
  \key aes \major
  \time 4/4
  \tempo "Movo de milita marŝo."
  \partial 4
  s4 |  % 0
  \repeat segno 3 {
    s1*16 \section |  % 1-16
    \alternative {
      \volta 1,2 {
        s1*2 |  % 17-18
      }
      \volta 3 \volta #'() {
        \section
        \sectionLabel \markup { \coda "Kodo (coda)" }
      }
    }
  }
  s1*4 \fine  % 19-22
}

upper = {
  es'8.\f es'16 |  % 0
  \repeat segno 3 {
    <c' aes'>8-^ <es' bes'>-^ <aes' c''>-^ <bes' des''>-^
    <c'' es''>8-^ r8 <des' es' g'>8. <des' es' g'>16 |  % 1
    <c' es' aes'>8 r8 <c' es' aes'>8. <c' es' aes'>16
    <c' es' aes'>8 r8 <c' es'>8.\p <c' es'>16 |  % 2
    <c' es'>4( <aes c'>8) r8
    << { aes'8. es'16 <aes' c''>8. aes'16 } \\ { <c' es'>4 es'8 r8 } >> |  % 3
    <es' g' bes' es''>2\>( <es' aes' c''>8\!) r8 es'8. <es' aes'>16 |  % 4
    <es' aes' c''>4( <es' aes'>8) r8
    << { es''8. c''16 c''8. bes'16 } \\ { <es' g'>4( <f' aes'>8) r8 } >> |  % 5
    << { bes'2( aes'8) } \\ { es'8 r8 <des' es'>4 <c' es'>8 } >>
    r8 <c' es'>8.\p <c' es'>16 |  % 6
    <c' es'>4( <aes c'>8) r8
    << { aes'8. es'16 <aes' c''>8. aes'16 } \\ { <c' es'>4 <c' f'>4 } >> |  % 7
    <es' g' es''>2( <g' c''>8) r8 g'8. <g' c''>16 |  % 8
    % The source prints no natural before the F on the fourth beat, after
    % the F sharp on the first; the F begins the dominant seventh chord on
    % G that bar 10 holds with F natural.
    <fis' c'' es''>4( <g' c''>8) r8
    << { es''8. d''16 c''8. b'16 } \\ { <es' aes'>4 <f' g'>4 } >> |  % 9
    << { <f' g' d''>2( <g' c''>8) } \\ { r4 c'8 d'8 es'8 } >>
    r8 <es' g' c''>8. <es' g' c''>16 |  % 10
    <des' f' g' des''>4 <bes des' f'>4 <bes des' es' g'>4
    << { aes'8 bes'8 } \\ { <bes des' es'>8 bes8 } >> |  % 11
    <aes c' es'>2( <aes bes f'>8) r8 <aes bes f'>8 <aes c' f'>8 |  % 12
    <des' f' g'>4\<-"Fortigante." <c' f' aes'>4 <bes f' g' bes'>4
    <b f' g' b'>4 |  % 13
    <c' e' g' c''>2\!( <des' es' g' des''>8) r8
    <es' g' bes' es''>8.\p <es' g' bes' es''>16 |  % 14
    <es' aes' c'' es''>4\< <c' es' aes' c''>4
    <aes' c'' es'' aes''>8. <es' es''>16 <c'' es'' aes'' c'''>8. <aes' aes''>16 |  % 15
    <<
      { \voiceOne <f'' es'''>2\!( <bes'' des'''>8) }
      \new Voice { \voiceTwo a''4 bes''8 c'''8 f''8 }
    >>
    \oneVoice r8 <des' fes' aes' des''>4-^ |  % 16
    \alternative {
      \volta 1,2 {
        <es' aes' c''>4\p( <c' es'>8) r8
        << { c''8. bes'16 des''8. g'16 } \\ { <des' aes'>4 <des' fes'>8. <des' es'>16 } >> |  % 17
        <des' es' bes'>2( <c' es' aes'>8) r8 es'8. es'16 |  % 18
      }
      \volta 3 \volta #'() { }
    }
  }
  <es' aes' c''>4\p( <c' es'>8) r8
  << { c''8. bes'16 des''8. f''16 } \\ { <f' aes'>4 <f' aes'>4 } >> |  % 19
  <<
    { \voiceOne <es' g' es''>2-"rit."( }
    \new Voice { \voiceTwo r4 <des' es'>4-^ }
  >>
  \oneVoice <c' es' aes'>8) r8 es'8.\f-"al tempo" es'16 |  % 20
  <c' aes'>8\< <es' bes'> <aes' c''> <bes' des''>
  <c'' es''>8\! r8 <des' es' g'>8. <des' es' g'>16 |  % 21
  <c' es' aes'>8 r8 <aes' c'' es'' aes''>8.\ff <aes' c'' es'' aes''>16
  <aes' c'' es'' aes''>4~ <aes' c'' es'' aes''>8 r8 |  % 22
}

lower = {
  \clef bass
  es8. es16 |  % 0
  \repeat segno 3 {
    <c aes>8-^ <es bes>-^ <aes c'>-^ <bes des'>-^ <c' es'>8-^ r8 <es, es>4-^ |  % 1
    <aes, es aes>8 r8 <aes,, aes,>8. <aes,, aes,>16
    <aes,, aes,>8 r8 <aes, es>8. <aes, es>16 |  % 2
    <aes, es aes>4( <aes, es g>8) r8 <aes, f>4( <aes, es>8) r8 |  % 3
    << { des8 es f g } \\ { aes,2 } >> aes8 r8 c'8. <aes c'>16 |  % 4
    <es aes c'>4( <f aes c'>8) r8 <c g c'>4( <d aes c'>8) r8 |  % 5
    <es g des'>8 r8 <es, es>4( <aes, aes>8) r8 <aes, es>8. <aes, es>16 |  % 6
    <aes, es>4 <aes, es>8 r8 <aes, es>4 <f, f>4-^ |  % 7
    <c, c>8 <es, es> <g, g> <c c'> <es es'>8 r8 es'8. <c' es'>16 |  % 8
    <aes c' es'>4 <g c' es'>8 r8 <f c'>4 << { c'8. b16 } \\ { <g d'>4 } >> |  % 9
    <g, g>4 <a, a>8 <b, b>8 <c c'>8 r8 <c c'>8. <c c'>16 |  % 10
    <bes, bes>4 <aes, aes>4 <g, g>8 <f, f> <es, es> <des, des> |  % 11
    <c, c>8 <aes,, aes,> <bes,, bes,> <c, c> <des, des>8 r8 <des, des>8 <c, c>8 |  % 12
    <bes,, bes,>4 <c, c>4 <des, des>8 <g, g> <f, f> <des, des> |  % 13
    <c, c>8 <g, g> <e, e> <c, c> <bes,, bes,>8 r8 <des des'>8. <des des'>16 |  % 14
    <c c'>4 <aes, aes>4 <g, g>4 <ges, ges>4 |  % 15
    <f, f>4 <g, g>8 <a, a> <bes, bes>8 r8 <bes,, bes,>4-^ |  % 16
    \alternative {
      \volta 1,2 {
        <es, es>4( <c es aes>8) r8 <f, f>4 << { aes8. bes16 } \\ { bes,4 } >> |  % 17
        <<
          { \voiceTwo r4 <es, es>4-^( }
          \new Voice { \voiceOne <es g>2 }
        >>
        \oneVoice <aes, aes>8) r8 es8. es16 |  % 18
      }
      \volta 3 \volta #'() { }
    }
  }
  <es, es>4( <c es aes>8) r8 <des aes c'>4 <bes, bes>4 |  % 19
  <<
    { \voiceTwo r4 <es, es>4-^ }
    \new Voice { \voiceOne <es bes des'>2 }
  >>
  \oneVoice <aes, aes>8 r8 es8. es16 |  % 20
  <c aes>8 <es bes> <aes c'> <bes des'> <c' es'>8 r8 <es, es>4-^ |  % 21
  <aes,, aes,>8 r8 <aes, aes>8. <aes, aes>16 <aes, aes>4~ <aes, aes>8 r8 |  % 22
}

\score {
  \new PianoStaff <<
    \new Staff = "upper" << \global \upper >>
    \new Staff = "lower" << \global \lower >>
  >>
  \layout { }
}

\score {
  \unfoldRepeats
  \new PianoStaff <<
    \new Staff = "upper" << \global \upper >>
    \new Staff = "lower" << \global \lower >>
  >>
  \midi {
    \tempo 4 = 96
    % Each dynamic, written in the upper staff, applies to both hands.
    \context {
      \Voice
      \remove "Dynamic_performer"
    }
    \context {
      \PianoStaff
      \consists "Dynamic_performer"
    }
  }
}
