\version "2.26.0"

\header {
  title = "Ol' Man River"
  subtitle = "from Show Boat"
  subsubtitle = "Joe and Male Chorus"
  poet = "Oscar Hammerstein II"
  mutopiacomposer = "KernJ"
  mutopiainstrument = "Voice, Male Chorus, Piano, Ukulele"
  date = "1926-1927"
  source = "New York: T. B. Harms, 1927 (plate T.B.H.Co. 308-5)"
  style = "Song"
  maintainer = "Yiyu Zhou"
  license = "CC0-1.0"
  moreInfo = "<p>From the musical play <i>Show Boat</i> (1927).  The source is two copies of the sheet music in the University of Alberta Library; the library's scan of both is at <a href='https://archive.org/details/SM000516'>the Internet Archive</a>.  The chord diagrams of the source, for a ukulele tuned B-flat, E-flat, G, C, are included.</p><p>The verse keeps the words of the 1927 source, which open with a racial slur.  The typesetter and the Mutopia Project do not condone racism; the original wording is kept purely to preserve the history of the song.  Later versions replace the slur, for example with &ldquo;darkies&rdquo; in the 1936 film and &ldquo;colored folks&rdquo; in the 1946 revival, or begin the line &ldquo;Here we all work&rdquo;, as some revivals do.</p>"
}

% LilyPond has no ffz, which the source prints in bar 2
ffz = #(make-dynamic-script "ffz")

global = {
  \key es \major
  \time 2/2
  \tempo "Moderato"
  \skip 1*8 \section | % 1-8
  \skip 1*8 \section | % 9-16
  \skip 1*17 \section | % 17-33
  \time 4/4
  \tempo "Very slow"
  \sectionLabel "Burthen"
  \repeat volta 2 {
    \skip 1*30 | % 34-63
    \alternative {
      {
        \skip 1*2 | % 64-65
      }
      {
        \skip 1*2 | % 66-67
      }
    }
  }
  \fine
}

% Ukulele tuned a semitone above D tuning, as the source prints it
ukuleleTuning = \stringTuning <bes' es' g' c''>

ukulele = {
  s1*8 | % 1-8
  \barNumberCheck 9
  <bes'\4 es'\3 g'\2 es''\1>1 | % 9
  <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 as'\2 c''\1>2 | % 10
  <bes'\4 es'\3 g'\2 es''\1>1 | % 11
  <bes'\4 es'\3 g'\2 es''\1>2 <bes'\4 f'\3 as'\2 d''\1>2 | % 12
  <bes'\4 es'\3 g'\2 des''\1>1 | % 13
  <bes'\4 es'\3 g'\2 des''\1>2 <c''\4 es'\3 as'\2 c''\1>2 | % 14
  <bes'\4 es'\3 g'\2 es''\1>2. <c''\4 es'\3 g'\2 c''\1>4 | % 15
  <c''\4 f'\3 a'\2 es''\1>4 <bes'\4 f'\3 as'\2 d''\1>4 <bes'\4 es'\3 g'\2 es''\1>2 | % 16
  <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 ges'\3 a'\2 es''\1>2 | % 17
  <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 es'\3 g'\2 c''\1>2 | % 18
  <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 es'\3 g'\2 c''\1>2 | % 19
  <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 ges'\3 a'\2 c''\1>2 | % 20
  <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 ges'\3 a'\2 es''\1>2 | % 21
  <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 ges'\3 a'\2 es''\1>2 | % 22
  <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 e'\3 g'\2 c''\1>4 <c''\4 ges'\3 a'\2 es''\1>4 | % 23
  <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 f'\3 as'\2 es''\1>4 <bes'\4 f'\3 as'\2 d''\1>4 | % 24
  <bes'\4 es'\3 g'\2 des''\1>1 | % 25
  <bes'\4 es'\3 g'\2 des''\1>2 <c''\4 es'\3 as'\2 c''\1>2 | % 26
  <bes'\4 e'\3 g'\2 c''\1>1 | % 27
  <bes'\4 e'\3 g'\2 c''\1>2 <c''\4 f'\3 as'\2 c''\1>2 | % 28
  <b'\4 f'\3 as'\2 d''\1>1 | % 29
  <b'\4 f'\3 as'\2 d''\1>2 <bes'\4 es'\3 g'\2 es''\1>2 | % 30
  <b'\4 f'\3 as'\2 des''\1>1 | % 31
  <b'\4 f'\3 as'\2 des''\1>4 <bes'\4 f'\3 as'\2 d''\1>4 <bes'\4 es'\3 g'\2 es''\1>2 | % 32
  <b'\4 f'\3 as'\2 d''\1>2 <bes'\4 f'\3 as'\2 d''\1>2 | % 33
  \repeat volta 2 {
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 g'\2 c''\1>2 | % 34
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 as'\2 c''\1>2 | % 35
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 f'\3 as'\2 es''\1>2 | % 36
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 g'\2 c''\1>2 | % 37
    <bes'\4 f'\3 as'\2 d''\1>1 | % 38
    <bes'\4 f'\3 as'\2 es''\1>2 <bes'\4 f'\3 as'\2 d''\1>2 | % 39
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 as'\2 c''\1>2 | % 40
    <bes'\4 es'\3 g'\2 es''\1>1 | % 41
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 g'\2 c''\1>2 | % 42
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 as'\2 c''\1>2 | % 43
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 g'\2 c''\1>2 | % 44
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 ges'\3 a'\2 es''\1>2 | % 45
    <bes'\4 f'\3 as'\2 d''\1>2 <bes'\4 f'\3 bes'\2 es''\1>2 | % 46
    <c''\4 es'\3 as'\2 c''\1>2 <bes'\4 f'\3 as'\2 d''\1>2 | % 47
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 as'\2 c''\1>2 | % 48
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 g'\2 c''\1>4 <c''\4 ges'\3 a'\2 c''\1>4 | % 49
    <bes'\4 g'\3 bes'\2 d''\1>2 <d''\4 ges'\3 a'\2 c''\1>2 | % 50
    <bes'\4 g'\3 bes'\2 d''\1>2 <d''\4 ges'\3 a'\2 c''\1>2 | % 51
    <bes'\4 e'\3 g'\2 d''\1>2 <c''\4 ges'\3 a'\2 es''\1>2 | % 52
    <bes'\4 g'\3 bes'\2 d''\1>2 <d''\4 ges'\3 a'\2 c''\1>2 | % 53
    <bes'\4 g'\3 bes'\2 d''\1>2 <c''\4 ges'\3 a'\2 es''\1>2 | % 54
    <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 ges'\3 a'\2 es''\1>2 | % 55
    <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 ges'\3 a'\2 es''\1>2 | % 56
    <bes'\4 g'\3 g'\2 d''\1>2 <c''\4 f'\3 as'\2 c''\1>4 <bes'\4 f'\3 as'\2 d''\1>4 | % 57
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 g'\2 c''\1>2 | % 58
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 as'\2 c''\1>2 | % 59
    <bes'\4 es'\3 g'\2 es''\1>2 <bes'\4 f'\3 as'\2 d''\1>2 | % 60
    <c''\4 es'\3 g'\2 es''\1>2 <c''\4 f'\3 a'\2 es''\1>2 | % 61
    <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 g'\2 es''\1>2 | % 62
    <c''\4 es'\3 as'\2 c''\1>2 <bes'\4 f'\3 as'\2 d''\1>2 | % 63
    \alternative {
      {
        <bes'\4 es'\3 g'\2 es''\1>2 <b'\4 es'\3 as'\2 es''\1>2 | % 64
        <bes'\4 es'\3 g'\2 es''\1>4 <c''\4 f'\3 as'\2 es''\1>4 <bes'\4 f'\3 as'\2 d''\1>2 | % 65
      }
      {
        <bes'\4 es'\3 g'\2 es''\1>2 <c''\4 es'\3 as'\2 es''\1>4 <bes'\4 f'\3 as'\2 d''\1>4 | % 66
        <bes'\4 es'\3 g'\2 es''\1>1 | % 67
      }
    }
  }
}

melody = {
  R1*8 | % 1-8
  \barNumberCheck 9
  bes'8\p-"JOE (SOLO)" as' g'4 g' bes'8 as' | % 9
  g'4 bes' c'' es'' | % 10
  bes'8 as' g'4 g' bes'8 as' | % 11
  g'4 es' f'2 | % 12
  g'8 f' es'4 es' g'8 f' | % 13
  es'4 es' f' as' | % 14
  g'8 f' es'4 es' g'8 f' | % 15
  es'4 f' es'2 | % 16
  d''4\mf-"MALE CHORUS" bes' c''4. es''8 | % 17
  d''4 bes' c''4. es''8 | % 18
  d''4 bes' c'' es'' | % 19
  d''4 bes' c''2 | % 20
  bes'4 g' a'4. c''8 | % 21
  bes'4 g' a'4. c''8 | % 22
  bes'4 g' a'4.-"rall." c''8 | % 23
  bes'4 g' as'2\> | % 24
  bes'8\p-"JOE (SOLO)"-"a tempo" as' g'4 g' bes'8 as' | % 25
  g'4 bes' c'' es'' | % 26
  bes'8 as' g'4 g' bes'8 as' | % 27
  g'4 as' f'2 | % 28
  as'8\dim g' f'4 f' as'8 g' | % 29
  f'4 f' g' bes' | % 30
  as'8 g' f'4 f' as'8 g' | % 31
  f'4 g' es'2~ | % 32
  es'4-"rall." r4 r2 | % 33
  \repeat volta 2 {
    bes4\p-"con sentimento" bes c'8 es'4 c'8 | % 34
    bes4 bes c'8 es'4 f'8 | % 35
    g'4 g' f'8 es'4 f'8 | % 36
    g'4 bes' c''8\< bes'4 c''8\! | % 37
    bes'4\p bes' g'8 f'4 g'8 | % 38
    bes'4 bes' g'8 f'4 g'8 | % 39
    es'1~ | % 40
    es'2~ es'4 r8 bes | % 41
    bes4 bes c'8 es'4 c'8 | % 42
    bes4 bes c'8 es'4 f'8 | % 43
    g'4 bes' c''8 bes'4 c''8 | % 44
    es''4 es''\< d''8 c''4 d''8\! | % 45
    bes'4 bes' g'8 f'4 g'8 | % 46
    bes'4 bes' g'8 f'4 g'8 | % 47
    es'1~ | % 48
    es'4 r4 r2 | % 49
    d''4\p bes' c''4. es''8 | % 50
    d''4 bes' c''2 | % 51
    d''8. d''16 bes'4 c''8. c''16 es''4 | % 52
    d''4 bes' c''2 | % 53
    bes'8 r8 g'4 a'2 | % 54
    bes'4 g'4 a'2 | % 55
    bes'8. bes'16 g'8. g'16 a'4 c''8. c''16 | % 56
    bes'4 g'4 \after 4. \! f'2\> | % 57
    bes4\pp bes4 c'8\cresc es'4 c'8 | % 58
    bes4 bes4 c'8 es'4 f'8 | % 59
    g'4 bes'4 c''8 bes'4 c''8 | % 60
    es''4 \after 8 \< <es' es''>4 <f' f''>8 <es' es''>4 <f' f''>8\! | % 61
    <g' g''>4\f q <f' f''>8\cresc <es' es''>4 <f' f''>8 | % 62
    <g' g''>4 q <f' f''>8 <es' es''>8 <f' f''>4 | % 63
    \alternative {
      {
        <es' es''>4\! r4 r2 | % 64
        R1 | % 65
      }
      {
        <es' es''>1~ | % 66
        <es' es''>4 r4 r2 | % 67
      }
    }
  }
}

words = \lyricmode {
  Nig -- gers all work on de % 9
  Mis -- sis -- sip -- pi, % 10
  Nig -- gers all work while de % 11
  white folks play, % 12
  Pull -- ing dose boats from de % 13
  dawn to sun -- set, % 14
  Git -- tin' no rest till de % 15
  judge -- ment day. % 16
  Don't look up an' % 17
  don't look down, you % 18
  don't dast make de % 19
  white boss frown; % 20
  Bend your knees an' % 21
  bow yo' head, an' % 22
  pull dat rope un -- % 23
  til yo're dead. % 24
  Let me go 'way from de % 25
  Mis -- sis -- sip -- pi, % 26
  Let me go 'way from de % 27
  white men boss, % 28
  Show me dat stream called de % 29
  riv -- er Jor -- dan, % 30
  Dat's de ol' stream dat I % 31
  long to cross. __ % 32
  % 33: no syllables (tied)
  Ol' man riv -- er, dat % 34
  ol' man riv -- er, He % 35
  must know sump -- in', but % 36
  don't say noth -- in', He % 37
  just keeps roll -- in' He % 38
  keeps on roll -- in' a -- % 39
  long. __ % 40
  He % 41
  don't plant 'ta -- ters, he % 42
  don't plant cot -- ton, An' % 43
  dem dat plants 'em is % 44
  soon for -- got -- ten; But % 45
  ol' man riv -- er he % 46
  jes keeps roll -- in' a -- % 47
  long. __ % 48
  % 49: no syllables (tied)
  You an' me, we % 50
  sweat and strain, % 51
  Bo -- dy all ach -- in' an' % 52
  racked wid pain. % 53
  "\"Tote" dat "barge!\"" % 54
  "\"Lift" dat "bale,\"" % 55
  Git a lit -- tle drunk an' you'll % 56
  land in jail. % 57
  Ah gits wea -- ry an' % 58
  sick of try -- in', Ahm % 59
  tired of liv -- in' An' % 60
  feared of dy -- in', But % 61
  Ol' man riv -- er he % 62
  jes keeps roll -- in' a -- % 63
  long. % 64
  % 65: no syllables
  long. __ % 66
  % 67: no syllables (tied)
}

upper = {
  bes'4->\ff-"deliberato" bes'-> c''8-> es''4-> c''8-> | % 1
  <<
    {
      \voiceOne r4 <g'' bes''>8-. <f'' as''>-. <es'' g''>4-. <es'' g''>-. | % 2
      <g'' bes''>8-. <f'' as''>-. <es'' g''>4-. <es'' g''>2-> | % 3
    }
    \new Voice {
      \voiceTwo bes'1-^\ffz~ | % 2
      bes'1 | % 3
    }
  >> \oneVoice
  << { \voiceOne es'4\f es' f'8 es'4 f'8 } \new Voice { \voiceTwo <as ces'>2 <as es'> } >> \oneVoice | % 4
  << { \voiceOne g'4 g' f'8 es'4 f'8 } \new Voice { \voiceTwo <bes es'>4 <g d'> <g c'>2 } >> \oneVoice | % 5
  << { \voiceOne <es' g'>4-"poco rall. e dim." <es' g'> <d' f'>8\> <c' es'> <d' f'>4 } \new Voice { \voiceTwo as2 as } >> \oneVoice | % 6
  <g es'>2.\p bes16(\< c' es' g'\! | % 7
  << { \voiceOne \after 4. \> bes'1)\mf\fermata } \new Voice { \voiceTwo es'4( c'-"rit." d'2\fermata) } >> \oneVoice | % 8
  << { \voiceOne bes'8\p-"a tempo" as' g'4\arpeggio g'\arpeggio bes'8 as' } \new Voice { \voiceTwo r4 <bes es'>-.\arpeggio <bes es'>-.\arpeggio r4 } >> \oneVoice | % 9
  << { \voiceOne g'4\arpeggio bes'\arpeggio c'' es''\arpeggio } \new Voice { \voiceTwo <bes es'>4-.\arpeggio <bes es' g'>-.\arpeggio r <es' as' c''>-.\arpeggio } >> \oneVoice | % 10
  << { \voiceOne bes'8 as' g'4\arpeggio g'\arpeggio bes'8 as' } \new Voice { \voiceTwo r4 <bes es'>-.\arpeggio <bes es'>-.\arpeggio r4 } >> \oneVoice | % 11
  << { \voiceOne g'4\arpeggio es'\arpeggio f'2 } \new Voice { \voiceTwo <bes es'>4-.\arpeggio <g bes>-.\arpeggio r4 <as bes d'>-.\arpeggio } >> \oneVoice | % 12
  << { \voiceOne g'8 f' es'4\arpeggio es'\arpeggio g'8 f' } \new Voice { \voiceTwo r4 <g des'>-.\arpeggio <g des'>-.\arpeggio r4 } >> \oneVoice | % 13
  << { \voiceOne es'4\arpeggio es'\arpeggio f' as'\arpeggio } \new Voice { \voiceTwo <g des'>4-.\arpeggio <g des'>-.\arpeggio r <as c' es'>-.\arpeggio } >> \oneVoice | % 14
  << { \voiceOne g'8 f' es'4\arpeggio es'\arpeggio g'8 f' } \new Voice { \voiceTwo r4 <g bes>-.\arpeggio <g bes>-.\arpeggio r4 } >> \oneVoice | % 15
  <a es'>4 <as d' f'> <g bes es'>2 | % 16
  << { \voiceOne <bes' d''>4\mf <g' bes'> } \new Voice { \voiceTwo d'2 } >> \oneVoice <g' a' c''>4. <fis' c'' es''>8 | % 17
  << { \voiceOne <bes' d''>4 bes' } \new Voice { \voiceTwo d'2 } >> \oneVoice <g' c''>4. <a' es''>8 | % 18
  <bes' d''>4. <g' bes'>8 <a' c''>4. <es' c'' es''>8 | % 19
  <d' bes' d''>4 << { \voiceOne <g' bes'>4 c''2 } \new Voice { \voiceTwo f'8( es' <d' fis'>2) } >> \oneVoice | % 20
  <d' bes'>4 <bes g'> <c' a'>4. <es' c''>8 | % 21
  <d' bes'>4 <bes g'> <c' a'>4. <es' c''>8 | % 22
  <d' bes'>4 <bes g'> << { \voiceOne a'4.-"rall." c''8 } \new Voice { \voiceTwo <c'~ g'>4( <c' fis'>) } >> \oneVoice | % 23
  <d' g' bes'>4 <bes d' g'> << { \voiceOne as'2-> } \new Voice { \voiceTwo <as~ es'>4(\> <as d'>)\! } >> \oneVoice | % 24
  % Lower line as the main voice in bars 25-26, so that its tie crosses the bar
  << { \voiceTwo \after 8 \< des'2.\p-"a tempo" des'4~\! } \new Voice { \voiceOne <g' bes'>8 <f' as'> <es' g'>4 <es' g'> <g' bes'>8 <f' as'> } >> \oneVoice | % 25
  << { \voiceTwo des'2 c'4( es') } \new Voice { \voiceOne <es' g'>4 \after 8 \> <g' bes'> <as' c''> <c'' es''>\! } >> \oneVoice | % 26
  << { \voiceOne bes'8\< as' } \new Voice { \voiceTwo e'4 } >> \oneVoice <bes e' g'>4 <bes e' g'>\! <des' e' bes'>8 <c' e' as'> | % 27
  <bes e' g'>4\> <bes e' as'> << { \voiceOne \after 4 \! <c' f'>2 } \new Voice { \voiceTwo bes4( as) } >> \oneVoice | % 28
  << { \voiceOne as'8\dim g' } \new Voice { \voiceTwo <ces' f'>4 } >> \oneVoice <as ces' f'>4 <as ces' f'> << { \voiceOne as'8 g' } \new Voice { \voiceTwo <ces' f'>4 } >> \oneVoice | % 29
  <as ces' f'>4 <as ces' f'> <g bes g'> <bes es' g' bes'>\arpeggio | % 30
  % Lower line as the main voice in bars 31-33, so that its tie and hairpin cross the bar
  << { \voiceTwo <ces' des' f'>4 <ces' des'> <ces' des'> <ces'~ des'~ f'> } \new Voice { \voiceOne as'8 g' f'4 f' as'8 g' } >> \oneVoice | % 31
  <ces' des' f'>4 <as d' g'> << { \voiceTwo <g bes>2\< } \new Voice { \voiceOne es'4( g') } >> \oneVoice | % 32
  << { \voiceTwo <as ces'>2\f-"rall." <as bes>4 <d as> } \new Voice { \voiceOne g'4( f' d' c') } >> \oneVoice | % 33
  \repeat volta 2 {
    << { \voiceOne bes4\arpeggio\p bes c'8\arpeggio es'4 c'8 } \new Voice { \voiceTwo <es g>2\arpeggio <es g>\arpeggio } >> \oneVoice | % 34
    << { \voiceOne bes4\arpeggio bes c'8\arpeggio es'4 f'8 } \new Voice { \voiceTwo <es g>2\arpeggio <as c'>\arpeggio } >> \oneVoice | % 35
    << { \voiceOne g'4\arpeggio g' f'8\arpeggio es'4 f'8 } \new Voice { \voiceTwo <g bes>2\arpeggio <as c'>\arpeggio } >> \oneVoice | % 36
    << { \voiceOne g'4\arpeggio bes' c''8\arpeggio\< bes'4 c''8\! } \new Voice { \voiceTwo <g bes es'>2\arpeggio <c' es'>\arpeggio } >> \oneVoice | % 37
    << { \voiceOne bes'4--\arpeggio\p bes'-- g'8\arpeggio f'4 g'8 } \new Voice { \voiceTwo <bes d'>2\arpeggio c'\arpeggio } >> \oneVoice | % 38
    << { \voiceOne bes'4--\arpeggio bes'-- g'8 f'4 g'8 } \new Voice { \voiceTwo <bes es'>2\arpeggio c'4( d') } >> \oneVoice | % 39
    << { \voiceOne es'1~ } \new Voice { \voiceTwo r4 bes8 g c' as4 f8 } >> \oneVoice | % 40
    << { \voiceOne es'2~ es'4 r8 bes } \new Voice { \voiceTwo bes4( g~ g) r4 } >> \oneVoice | % 41
    << { \voiceOne bes4\arpeggio bes c'8\arpeggio es'4 c'8 } \new Voice { \voiceTwo <es g>2\arpeggio <es g>\arpeggio } >> \oneVoice | % 42
    << { \voiceOne bes4\arpeggio bes c'8\arpeggio es'4 f'8 } \new Voice { \voiceTwo <es g>2\arpeggio <as c'>2\arpeggio } >> \oneVoice | % 43
    << { \voiceOne g'4\arpeggio bes' c''8\arpeggio bes'4 c''8 } \new Voice { \voiceTwo <g bes es'>2\arpeggio <c' es' g'>2\arpeggio } >> \oneVoice | % 44
    << { \voiceOne es''4\arpeggio es'' d''8\arpeggio c''4 d''8 } \new Voice { \voiceTwo <es' bes'>2\arpeggio\< \after 4. \! <es' a'>2\arpeggio } >> \oneVoice | % 45
    << { \voiceOne bes'4\arpeggio bes' g'8\arpeggio f'4 g'8 } \new Voice { \voiceTwo <d' as'>2\arpeggio <as c' es'>2\arpeggio } >> \oneVoice | % 46
    << { \voiceOne bes'4\arpeggio bes' g'8\arpeggio f'4 g'8 } \new Voice { \voiceTwo <c' es' as'>2\arpeggio <as c' d'>2\arpeggio } >> \oneVoice | % 47
    <<
      {
        \voiceOne es'1~ | % 48
        es'4 d'8( es' fis' g' bes' a') | % 49
      }
      \new Voice {
        \voiceTwo <g bes>4 q\> c'8 as4 c'8 | % 48
        <g bes>4\! r4\< c'4~ <c' fis'>4\! | % 49
      }
    >> \oneVoice
    << { \voiceOne d''4( bes' c''4. es''8 } \new Voice { \voiceTwo g'2\p( fis'2) } >> \oneVoice | % 50
    << { \voiceOne d''4 bes' c''2) } \new Voice { \voiceTwo g'4.( f'8 es'4 d') } >> \oneVoice | % 51
    << { \voiceOne d''8.( d''16 bes'4 c''8. c''16 es''4 } \new Voice { \voiceTwo d'2 es'2 } >> \oneVoice | % 52
    << { \voiceOne d''4 bes' c''2) } \new Voice { \voiceTwo d'4~ <d' g'>4 <d' fis'>2 } >> \oneVoice | % 53
    <d' bes'>4( <bes g'> <c' a'> <es' c''> | % 54
    <d' bes'>4 <bes g'>4 <c' a'>4. <es' c''>8) | % 55
    << { \voiceOne bes'8.( bes'16 g'8. g'16 a'8. a'16 c''8. c''16 } \new Voice { \voiceTwo d'4( bes4 c'4 es'4) } >> \oneVoice | % 56
    << { \voiceOne bes'4 g'4 \after 4. \! f'2->)\> } \new Voice { \voiceTwo d'4 <bes d'>4 <as~ c'>4( <as d'>4) } >> \oneVoice | % 57
    << { \voiceOne bes4\arpeggio\pp bes4 c'8\arpeggio\cresc es'4 c'8 } \new Voice { \voiceTwo <es g>2\arpeggio <es g>2\arpeggio } >> \oneVoice | % 58
    << { \voiceOne bes4\arpeggio bes4 c'8\arpeggio es'4 f'8 } \new Voice { \voiceTwo <es g>2\arpeggio <as c'>2\arpeggio } >> \oneVoice | % 59
    << { \voiceOne g'4\arpeggio bes'4 c''8\arpeggio bes'4 c''8 } \new Voice { \voiceTwo <bes es' g'>2\arpeggio <d' as'>2\arpeggio } >> \oneVoice | % 60
    << { \voiceOne <es' es''>4\arpeggio q\< <f' f''>8\arpeggio <es' es''>4 <f' f''>8 } \new Voice { \voiceTwo <g' c''>2\arpeggio <a' c''>2\arpeggio } >> \oneVoice | % 61
    << { \voiceOne <g' g''>4\arpeggio\f q <f' f''>8\arpeggio\cresc <es' es''>4 <f' f''>8 } \new Voice { \voiceTwo <bes' es''>2\arpeggio <g' c''>2\arpeggio } >> \oneVoice | % 62
    << { \voiceOne <g' g''>4--\arpeggio q-- <f' f''>8--\arpeggio( <es' es''>8) } \new Voice { \voiceTwo <as' c''>2\arpeggio <as' bes'>4\arpeggio } >> \oneVoice <f' as' bes' f''>4--\arpeggio | % 63
    \alternative {
      {
        << { \voiceOne es''4--\! } \new Voice { \voiceTwo <es' g'>8->-"marc. e sostenuto" f'8 } >> \oneVoice es'4 << { \voiceOne es'4-> g'8 f'8 } \new Voice { \voiceTwo ces'2 } >> \oneVoice | % 64
        <bes es'>4-> <as c'>4-> << { \voiceOne \grace { c'16( d'16 } c'4)->( bes4) } \new Voice { \voiceTwo as2 } >> \oneVoice | % 65
      }
      {
        <es' g' bes' es''>4\ff-"allarg." << { \voiceOne es''4-^ g''8-^ es''4-^ c''8-^ } \new Voice { \voiceTwo bes'4-^ as'2-^ } >> \oneVoice | % 66
        <g' es''>4-^ r4 r2 | % 67
      }
    }
  }
}

lower = {
  bes4-> bes-> c'8-> es'4-> c'8-> | % 1
  <<
    {
      \voiceOne r4 <g es'>8-. <bes f'>-. <es' g'>4-. <es' g'>-. | % 2
      <g es'>8-. <bes f'>-. <es' g'>4-. <es' g'>2-> | % 3
    }
    \new Voice {
      \voiceTwo bes1-^~ | % 2
      bes1 | % 3
    }
  >> \oneVoice
  as,2 ces | % 4
  bes,4 b, c2 | % 5
  <f, c>2 <bes,, bes,> | % 6
  <es, bes,>2. r4 | % 7
  << { \voiceOne as1\fermata } \new Voice { \voiceTwo f2( bes,\fermata) } >> \oneVoice | % 8
  <es, es>4-. r r <bes,, bes,>-. | % 9
  r2 <as, as>4-. r | % 10
  <es, es>4-. r r <bes,, bes,>-. | % 11
  r2 <bes,, bes,>4-. r | % 12
  <es, es>4-. r r <es, es>-. | % 13
  r2 <as,, as,>4-. r | % 14
  <bes,, bes,>4 r r <c, c> | % 15
  <f, c>4 <bes,, bes,> <es, es> es,-. | % 16
  r4 <g, d> r <g, es> | % 17
  r4 <g, d> r <g, es> | % 18
  r4 <g, d> r <c g> | % 19
  r4 <g, g> <a, a>( <d, d>) | % 20
  << { \voiceOne g,4( d) g,( es) } \new Voice { \voiceTwo g,2 g, } >> \oneVoice | % 21
  << { \voiceOne g,4( d) g,( fis) } \new Voice { \voiceTwo g,2 g, } >> \oneVoice | % 22
  << { \voiceOne g4( f e es) } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 23
  <g, d>4 bes, f,->( bes,) | % 24
  r4 es,( es-.) r | % 25
  es,4( es-.) r as,-. | % 26
  r4 c,( c-.) r | % 27
  c,4( c-.) f,( f-.) | % 28
  r4 d,( d-.) r | % 29
  d,4( d-.) es,( es-.) | % 30
  <des, as,>4 <des, as,> <des, as,> <des, as,>~ | % 31
  <des, as,>4 <bes,, bes,> <es, bes,>2 | % 32
  % Curve before es and bes,, read as an arpeggio
  << { \voiceOne es4\arpeggio( d) bes,,( bes,) } \new Voice { \voiceTwo bes,,2\arpeggio s2 } >> \oneVoice | % 33
  \repeat volta 2 {
    <es, bes,>2\arpeggio <c, g, c>\arpeggio | % 34
    <es, bes,>2\arpeggio <as, es>\arpeggio | % 35
    <es, bes,>2\arpeggio <as,, as,>\arpeggio | % 36
    <es, bes,>2\arpeggio <c g>\arpeggio | % 37
    <f as>2\arpeggio <bes, as>\arpeggio | % 38
    <f as>2\arpeggio <bes, as>\arpeggio | % 39
    <es, bes, g>4\arpeggio r4 <as, es>2 | % 40
    <es, bes,>2( es4-.) r4 | % 41
    <es, bes,>2\arpeggio <c, g, c>\arpeggio | % 42
    <es, bes,>2\arpeggio <as, es>2\arpeggio | % 43
    <es, bes,>2\arpeggio <c, g, c>2\arpeggio | % 44
    <g, g>2 <ges, ges>2 | % 45
    <f, f>2 <bes,, bes,>2 | % 46
    <f, f>2 <bes,, bes,>2 | % 47
    <es, es>4 r4 <as, es>2 | % 48
    <es, bes,>4 r4 es4( d) | % 49
    << { \voiceOne <bes d'>2( <a c'>2 } \new Voice { \voiceTwo r4 g-. r4 d-. } >> \oneVoice | % 50
    << { \voiceOne <g bes>2 <fis a>2) } \new Voice { \voiceTwo r4 g,-. r4 d-. } >> \oneVoice | % 51
    << { \voiceOne <e g>2( <fis a>2 } \new Voice { \voiceTwo r4 g,-. r4 d-. } >> \oneVoice | % 52
    << { \voiceOne <g bes>2 <a c'>2) } \new Voice { \voiceTwo r4 g,-. r4 d-. } >> \oneVoice | % 53
    << { \voiceOne d2( es2 } \new Voice { \voiceTwo r4 g,-. r4 g,-. } >> \oneVoice | % 54
    << { \voiceOne g2 fis2) } \new Voice { \voiceTwo r4 g,4-. r4 g,4-. } >> \oneVoice | % 55
    << { \voiceOne g4( d4 es4 fis4) } \new Voice { \voiceTwo r4 g,4-. r4 g,4-. } >> \oneVoice | % 56
    g4( g,4) as,4->( bes,4) | % 57
    <es, bes,>2\arpeggio <c, g, c>2\arpeggio | % 58
    <es, bes,>2\arpeggio <as, es>2\arpeggio | % 59
    <es, bes,>2\arpeggio <bes,, bes,>2 | % 60
    <c, c>2 <f,, f,>2 | % 61
    <bes,, bes,>2 <c, c>2 | % 62
    << { \voiceOne es'4-- es'4-- } \new Voice { \voiceTwo \acciaccatura f,8 f2 } >> \oneVoice <bes, f d'>8--\arpeggio( c'8) <bes, f d'>4--\arpeggio | % 63
    \alternative {
      {
        <es, bes, g>4\arpeggio r4 <as, es>2-> | % 64
        <g, es>4-> <f, es>4-> <bes, d>2-> | % 65
      }
      {
        <es, bes, g>4\arpeggio <g bes>4-^ <f c'>4-^ <bes d'>4-^ | % 66
        <es bes es'>4-^ r4 r2 | % 67
      }
    }
  }
}

\markup { Ukulele tuning: \concat { B \flat } \concat { E \flat } G C }

\score {
  <<
    \new FretBoards \with { stringTunings = \ukuleleTuning } \ukulele
    \new Staff = "voice" <<
      \global
      \new Voice = "melody" \melody
    >>
    \new Lyrics \lyricsto "melody" \words
    \new PianoStaff \with { instrumentName = "Piano" } <<
      % One roll across both voices of a chord
      \new Staff = "upper" \with {
        \consists "Span_arpeggio_engraver"
        connectArpeggios = ##t
      } << \global \upper >>
      \new Staff = "lower" \with {
        \consists "Span_arpeggio_engraver"
        connectArpeggios = ##t
      } << \global \clef bass \lower >>
    >>
  >>
  \layout { }
}

% Changes of tempo for MIDI, an editorial choice, since the source gives
% words only
midiTempo = {
  \skip 1*5 | % 1-5
  \tempo 2 = 66 \skip 1 | % 6
  \tempo 2 = 60 \skip 1 | % 7
  \tempo 2 = 52 \skip 2 \tempo 2 = 30 \skip 2 | % 8
  \tempo 2 = 76 \skip 1*14 | % 9-22
  \skip 2 \tempo 2 = 62 \skip 2 | % 23
  \tempo 2 = 56 \skip 1 | % 24
  \tempo 2 = 76 \skip 1*8 | % 25-32
  \tempo 2 = 60 \skip 1 | % 33
  % Quarter note = 52, as a property, since a \tempo would clash with "Very slow"
  \set Score.tempoWholesPerMinute = #52/4
  \repeat volta 2 {
    \skip 1*30 | % 34-63
    \alternative {
      {
        \skip 1*2 | % 64-65
      }
      {
        \tempo 4 = 44 \skip 1*2 | % 66-67
      }
    }
  }
}

\score {
  \unfoldRepeats
  <<
    \new Staff = "voice" \with { midiInstrument = "choir aahs" } <<
      \global
      \midiTempo
      \melody
    >>
    \new PianoStaff <<
      \new Staff = "upper" << \global \upper >>
      \new Staff = "lower" << \global \lower >>
    >>
  >>
  \midi {
    \tempo 2 = 76
    \context {
      \Score
      % Volume of ff for ffz, which the table of dynamics of LilyPond lacks
      dynamicAbsoluteVolumeFunction =
      #(lambda (text)
         (default-dynamic-absolute-volume
          (if (equal? text "ffz") "ff" text)))
    }
    % Each piano dynamic applies to both hands
    \context {
      \PianoStaff
      \consists "Dynamic_performer"
    }
  }
}
