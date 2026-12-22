\version "2.26.0"

\header {
  title = "Balm in Gilead"
  dedication = "To Prof. John Wesley Work, Fisk University Nashville, Tenn."
  composer = "Spiritual"
  arranger = "Arranged by H. T. Burleigh"
  meter = "Jer. VIII, 22"

  mutopiacomposer = "BurleighHT"
  mutopiaarranger = "H. T. Burleigh"
  mutopiainstrument = "Voice and Piano"
  date = "1919"
  source = "New York: G. Ricordi, 1919 (plate 116578)"
  style = "Song"
  maintainer = "Yiyu Zhou"
  license = "CC0-1.0"
}

global = {
  \key g \major
  \time 4/4
  \tempo "Andante"
  \partial 2
  s2 | % 0
  s1*46 | % 1-46
  \fine
}

% Bars 5-10, 21-26 and 37-42 of the voice
refrainVoice = {
  g'2. g'4 | % 5, 21, 37
  g'8 a'8 b'2\) g'4\( | % 6, 22, 38
  b'4. b'8 c''4 b'4 | % 7, 23, 39
  a'4( c''4)\) b'8\(( a'8) b'8 a'8 | % 8, 24, 40
  g'2. g'4 | % 9, 25, 41
  g'8 a'8 b'2\) g'4\( | % 10, 26, 42
}

% Bars 14-17 and 30-33 of the voice
verseVoice = {
  c''4\! d''2\) g'4\( | % 14, 30
  b'4 c''4 d''4\> b'4 | % 15, 31
  a'2.\!\) g'4\( | % 16, 32
  b'4 g'4\< b'4 b'4 | % 17, 33
}

voice = {
  % Page 3
  r2 | % 0
  R1*3 | % 1-3
  \barNumberCheck 4
  r2 b'8\mf\(( a'8) b'8 a'8 | % 4
  \refrainVoice % 5-10
  b'4. g'8 b'4 a'4 | % 11
  g'2.\fermata\) g'4\mf-"a tempo"\( | % 12
  % Page 4
  b'4 g'4\< b'4 b'4 | % 13
  \verseVoice % 14-17
  c''4\! d''2\) c''4 | % 18
  b'4-"rit." g'4\> b'4 a'4\< | % 19
  g'4( c''4\!) b'8-"a tempo"\(( a'8) b'8 a'8 | % 20
  % Page 5 begins at bar 25
  \refrainVoice % 21-26
  b'4.-"rit." g'8\> b'4 a'4 | % 27
  g'2.\!\)\fermata g'4-"a tempo"\( | % 28
  b'4 g'4 b'4\< b'4 | % 29
  \verseVoice % 30-33
  c''4\! d''2\) c''4\( | % 34
  b'4-"rit." g'4\> b'4 a'4\! | % 35
  g'4\<( c''4)\!\) b'8-"a tempo"\(( a'8) b'8 a'8 | % 36
  % Page 6
  \refrainVoice % 37-42
  b'4.-"rit." g'8 b'4 a'4 | % 43
  g'4( c''4) b'4\)\fermata g'4\p\( | % 44
  b'4.-"molto rit." g'8 b'4 a'4 | % 45
  g'1\) | % 46
}

voiceWords = \lyricmode {
  There is a Balm in Gil -- e -- ad, To make the wound -- ed whole __
  There is a Balm in Gil -- e -- ad, to heal the sin -- sick soul.
  Some --
  times I feel dis -- cour -- aged, And
  think my work’s in vain, But
  then the Ho -- ly Spir -- it, Re --
  vives my soul a -- gain There is a
  Balm in Gil -- e -- ad, to
  make the wound -- ed whole There is a
  Balm in Gil -- e -- ad, To heal the sin -- sick soul.
  If you can preach like Pe -- ter, If you can pray like Paul,
  Go home and tell your neigh -- bor, “He died to save us all.” __
  There is a
  Balm in Gil -- e -- ad, To make the wound -- ed whole __
  There is a Balm in
  % Gil-e-ad as in the other refrains, Gal-e-ad in the source
  Gil -- e -- ad, To heal the sin -- sick soul __ _
  To heal the sin -- sick soul.
}

% Bars 5-10, 21-26 and 37-42 of the right hand
refrainUpper = {
  <b g'>2. <b g'>4 | % 5, 21, 37
  <b g'>8 <c' a'>8 <d' b'>2 <b g'>4 | % 6, 22, 38
  <d' b'>4. <d' b'>8 <e' c''>4 <d' b'>4 | % 7, 23, 39
  <c' a'>4 <e' c''>4 <d' b'>8 <c' a'>8 <d' b'>8 <c' a'>8 | % 8, 24, 40
  <b g'>2. <b g'>4 | % 9, 25, 41
  <b g'>8 <c' a'>8 <d' b'>2 <b g'>4 | % 10, 26, 42
}

upper = {
  % Page 3
  <d' b'>8\mf( <c' a'>8 <d' b'>8 <c' a'>8 | % 0
  <b g'>2. <b g'>4 | % 1
  <b g'>8 <c' a'>8 <d' b'>2 <b g'>4 | % 2
  <d' b'>4. <b g'>8 <d' b'>4 <c' a'>4 | % 3
  <b g'>1) | % 4
  <>-"a tempo" \refrainUpper % 5-10
  <d' b'>4.-"rit." <b g'>8\> <d' b'>4 <c' a'>4 | % 11
  <b g'>1\fermata\! | % 12
  % Page 4
  <g' b'>4-"a tempo" <fis' g'>4\< <e' g' b'>4 <d' e' g' b'>4 | % 13
  <c' e' g' c''>4 <b d' fis' d''>2\! <c' e' g'>4 | % 14
  <g d' g' b'>4 <a d' g' c''>4\> <b d' g' d''>4 <cis' e' g' b'>4 | % 15
  <d' fis' a'>2.\! <e' g'>4 | % 16
  <g d' g' b'>4 <fis' g'>4\< <e' g' b'>4 <d' e' g' b'>4 | % 17
  <c' e' g' c''>4 <b e' gis' d''>2\! <a e' a' c''>4 | % 18
  <g' b'>4-"poco rit." << { \voiceOne \after 8 \> g'4 } \new Voice { \voiceTwo e'8 d'8 } >> \oneVoice <cis' g' b'>4 <c' d' a'>4\! | % 19
  <b g'>4\< <e' c''>4\! <d' b'>8-"a tempo" <c' a'>8 <d' b'>8 <c' a'>8 | % 20
  % Page 5 begins at bar 25
  \refrainUpper % 21-26
  <d' b'>4.-"rit." <b g'>8\> <d' b'>4 <c' a'>4\! | % 27
  \after 2. -"a tempo" <b g'>1\fermata | % 28
  <g' b'>4 <fis' g'>4 <e' g' b'>4\< <d' e' g' b'>4 | % 29
  <c' e' g' c''>4\! <b d' fis' d''>2 <c' e' g'>4 | % 30
  <g d' g' b'>4 <a d' g' c''>4 <b d' g' d''>4\> <cis' e' g' b'>4 | % 31
  <d' fis' a'>2.\! <e' g'>4 | % 32
  <g d' g' b'>4 <fis' g'>4\< <e' g' b'>4 <d' e' g' b'>4 | % 33
  <c' e' g' c''>4\! <b e' gis' d''>2 <a e' a' c''>4 | % 34
  <g' b'>4-"rit." << { \voiceOne \after 8 \> g'4 } \new Voice { \voiceTwo e'8 d'8 } >> \oneVoice <cis' g' b'>4 <c' d' a'>4\! | % 35
  <b g'>4\< <e' c''>4\! <d' b'>8-"a tempo" <c' a'>8 <d' b'>8 <c' a'>8 | % 36
  % Page 6
  \refrainUpper % 37-42
  <d' b'>4.-"rit." <b g'>8 <d' b'>4 <c' a'>4 | % 43
  <b d' g'>4\> <e' g' c''>4 <d' f' b'>4\fermata\! <c' e' g'>4\p | % 44
  <b d' fis' b'>4\<-"molto rit." <b e' g'>4 << { \voiceOne <e' b'>4\> <fis' a'>4 } \new Voice { \voiceTwo c'2 } >> \oneVoice | % 45
  <b d' g'>1\! | % 46
}

% Bars 13-20 and 29-36 of the left hand
verseLower = {
  s1*6 | % 13-18, 29-34
  << { \voiceOne d'4 c'8 b8 e4 fis4 } \new Voice { \voiceTwo d2 <d a>2 } >> \oneVoice | % 19, 35
  <g, d g>2 <d, d>2 | % 20, 36
}

lower = {
  % Page 3
  r2 | % 0
  << { \voiceOne r4 d4 g2 } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 1
  << { \voiceOne r4 d4 g2 } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 2
  << { \voiceOne r4 d4 fis4 e4 } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 3
  << { \voiceOne r4 d4 g2 } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 4
  << { \voiceOne r4 d4 g2-- } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 5
  << { \voiceOne r4 d4 g2-- } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 6
  << { \voiceOne r4 d4 g2-- } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 7
  << { \voiceOne r4 d4 fis2-- } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 8
  << { \voiceOne r4 d4 g2-- } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 9
  << { \voiceOne r4 d4 g2-- } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 10
  << { \voiceOne r4 d4 fis4 e4 } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 11
  << { \voiceOne r4 d4 g2\fermata } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 12
  % Page 4
  \verseLower % 13-20
  << { \voiceOne r4 d4( g4 d4) } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 21
  << { \voiceOne r4 d4( g4 d4) } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 22
  << { \voiceOne r4 d4( g4 d4) } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 23
  << { \voiceOne r4 d4( fis4 d4) } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 24
  % Page 5
  << { \voiceOne r4 d4( g4 d4) } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 25
  << { \voiceOne r4 d4( g4 d4) } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 26
  << { \voiceOne r4 d4( fis4 e4) } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 27
  << { \voiceOne r4 d4 g2\fermata } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 28
  \verseLower % 29-36
  % Page 6
  << { \voiceOne r4 d8 d8 g4 d4 } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 37
  << { \voiceOne r4 d8 d8 g4 d4 } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 38
  << { \voiceOne r4 d8 d8 g4 d4 } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 39
  << { \voiceOne r4 d8 d8 fis4 d4 } \new Voice { \voiceTwo g,1 } >> \oneVoice | % 40
  << { \voiceOne r4 d8 d8 g4 d4 } \new Voice { \voiceTwo <g,, g,>1 } >> \oneVoice | % 41
  << { \voiceOne r4 d8 d8 g4 d4 } \new Voice { \voiceTwo <g,, g,>1 } >> \oneVoice | % 42
  << { \voiceOne r4 d8 d8 fis4 e4 } \new Voice { \voiceTwo <g,, g,>1 } >> \oneVoice | % 43
  <g,, g,>2. <c, c>4 | % 44
  <b,, b,>4 <e, b,>4 <a,, a,>4 <d, d>4 | % 45
  << { \voiceOne r4 d8 d8 g2 } \new Voice { \voiceTwo <g,, g,>1 } >> \oneVoice | % 46
}

\score {
  <<
    \new Staff \with {
      instrumentName = "Voice"
      midiInstrument = "voice oohs"
    } <<
      \global
      \new Voice = "voice" \voice
    >>
    \new Lyrics \lyricsto "voice" \voiceWords
    \new PianoStaff \with { instrumentName = "Piano" } <<
      \new Staff = "upper" << \global \upper >>
      \new Staff = "lower" { \clef bass << \global \lower >> }
    >>
  >>
  \layout { }
  \midi {
    \tempo 4 = 72
    % Each piano dynamic applies to both hands
    \context {
      \PianoStaff
      \consists "Dynamic_performer"
    }
  }
}
