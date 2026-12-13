\version "2.19.15"

% Note - Character set converted to UTF-8 for source repository consistency
% For correct compilation with LilyPond 2.2 this change may need to be reverted

\include "header.ly"

TenorNotes = \relative c {

  \clef "violin_8"
  \autoBeamOff
  \key d \major

  \time 4/4


  R1*3 |
  fis'4. d8 d d r4 |
  % 5
  fis4. d8 d d r8 d16 d |
  % 6
  g8 fis r8 d16 d g8 fis r8 d |
  % 7
  e( a,4) a8 a4 r |
  % 8
  cis4. e8 d cis r4 |
  % 9
  cis4. e8 d cis r8 e16 e |
  % 10
  d8 cis r8 e16 e d8 cis r8 e |
  % 11
  d([ e] fis) d e4 r |
  % 12
  a,2 b4 cis4 |
  % 13
  d8 d, d'4. d8 cis4 |
  % 14
  b2 a4 r8 a16 a |
  % 15
  fis'8 e r8 e16 e fis8 e r8 e16 e |
  % 16
  d8 cis r8 e16 e d8 cis r4 |
  % 17
  d2 e4 fis4 |
  % 18
  g8 g, g4. g8 fis4 |
  % 19
  e2 d4 r8 d'16 d |
  % 20
  g8 fis r8 d16 d g8 fis r8 d16 d |
  % 21
  g8 fis r8 d16 d g8 fis r4 |
  r4 r8 d16 d cis8 a r8 d16 d |
  % 23
  b8 b r8 e16 e cis8 a16 a d4~ |
  % 24
  d4 cis4 d8 fis16 fis a8 fis |
  % 25
  a,2 b4 cis4 |
  % 26
  d8 d, d'4. d8 cis4 |
  % 27
  b2 a8 e'16 e cis8 a |
  % 28
  r8 d16 d fis8 d r8 e16 e cis8 a |
  % 29
  d2 e4 fis4 |
  % 30
  g8 g, g'4. g8 fis4 |
  % 31
  e2 d4. fis8 |
  % 32
  g4. g8 fis2 |
  r2 r4 d |
  % 34
  a4 d,4 a'4. a8 |
  % 35
  a1 | r2 a4 g8.[ fis16] |
  % 37
  fis2. d'4 |
  % 38
  e4 g4 a,4. a8 |
  % 39
  a4. g8 a4 d4 |
  % 40
  e4. d8 d4 e4 |
  % 41
  fis2 r |
  r1  |
  r2 r4 d |
  % 44
  a'4 cis,4 fis4 a,4 |
  % 45
  d4 cis8 b cis4( b8.[ a16]) |
  % 46
  a4 r4 r8 a8 d d |
  % 47
  d4 r8 b8[ e] cis d d |
  % 48
  d4( cis4) d4 r |
  r2 r8 d8 cis a |
  % 50
  fis'( e4) fis8 e e r8 e |
  % 51
  e4 cis4 r2 |
  r4 r8 e8 fis e r8 e |
  % 53
  fis e r8 e16 e fis8 e r8 e16 e |
  % 54
  fis8 e r4 r2 | r4 r8 e8 fis e r8 e |
  % 56
  fis e r8 e16 e fis8 e r8 e16 e |
  % 57
  fis8 e r4 r2 | r4 r8 d8 g fis r8 d |
  % 59
  g fis r8 d16 d g8 fis r8 d16 d |
  % 60
  g8 fis r4 r2 | r4 r8 b,8 cis b r8 b |
  % 62
  cis b r8 b16 b cis8 b r8 b16 b |
  % 63
  cis8 b r4 r2 | r4 r8 cis8 d cis r8 cis |
  % 65
  d cis r8 cis16 cis d8 cis r8 cis16 cis |
  % 66
  d4 d4 r2 |
  r d4 d4 |
  % 68
  e4. e8 d[ cis] d[ e] |
  % 69
  cis2 r2 |
  r8 a b cis fis, a a4~ |
  a gis4 a4 r4 |
  r8 a8 d cis b4. a8 |
  % 73
  g4 a8 b a2 |
  % 74
  a2 d4 d4 |
  % 75
  d1 ~ |
  d4. d8 d4 d4 |
  % 77
  d1 ~ |
  d4 r8 fis fis4 d4 |
  % 79
  d4 d4 b4 a8 a |
  % 80
  g4 a8 a a2 |
  % 81
  a4 r d4 d8.[ e16] |
  % 82
  fis4 r8 d8 d4 d8.[ e16] |
  % 83
  fis4 r d4 d4 |
  % 84
  fis4 r8 d8 d4 d8.[ e16] |
  % 85
  fis4 r  r d4 |
  % 86
  d4 a4 b4 a4 |
  % 87
  cis4 d8 d d4( cis4) |
  % 88
  fis4 r8 d g fis r8 d |
  % 89
  g fis r8 d g fis r8 d |
  % 90
  g fis r8 d16 d g8 fis r8 d16 d |
  % 91
  g8 fis r8 d16 d g8 fis r8 d16 d |
  % 92
  g8 fis r4 r a,4 |
  % 93
  b2. b4 |
  % 94
  a1-\fermata \bar "|."
}

TenorLyrics = \lyricmode {
  Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  For the Lord God Om -- ni -- po -- tent reign -- eth!
  Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  For the Lord God Om -- ni -- po -- tent reign -- eth!
  Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  Hal -- le -- lu -- jah!
  For the Lord God Om -- ni -- po -- tent reign -- eth!
  Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  For the Lord God Om -- ni -- po -- tent reign -- eth!
  Hal -- le -- lu -- jah!
  The king -- dom of this world is be -- come
  the king -- dom of our Lord and of His Christ, and of His Christ.
  And He shall reign for -- ev -- er and ev -- er.
  And He shall reign for -- ev -- er and ev -- er.
  And He shall reign for -- ev -- er and ev -- er.
  For -- ev -- er and ev -- er. Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  For -- ev -- er and ev -- er. Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  For -- ev -- er and ev -- er. Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  For -- ev -- er and ev -- er. Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  For -- ev -- er and ev -- er. Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!
  King of Kings, and Lord of Lords.
  And He shall reign,
  and He __ shall reign,
  and He shall reign for -- ev -- er and ev -- er.
  King of Kings, __ and Lord of Lords. __
  And He shall reign for -- ev -- er, for -- ev -- er and ev -- er.
  King of __ Kings, and Lord of __ Lords.
  King of Kings, and Lord of __ Lords.
  And He shall reign for -- ev -- er and ev -- er, for -- ev -- er and ev -- er, for -- ev -- er and ev -- er.
  Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah! Hal -- le -- lu -- jah!

}

TenorGermanLyrics = \lyricmode {
  %4
  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,  Hal -- le -- lu -- ja,  Hal -- le -- lu -- ja,
  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja, Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,  Hal -- le -- lu -- ja,

  %12
  denn Gott der Herr reg -- gie -- ret all --  mäch -- tig,

  %14
  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,
  %17
  denn Gott der Herr reg -- gie -- ret all --  mäch -- tig,
  %20
  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,  Hal -- le -- lu -- ja,

  %21
  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,
  %25
  denn Gott der Herr reg -- gie -- ret all --  mäch -- tig,
  %27
  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,  Hal -- le -- lu -- ja,
  %30
  denn Gott der Herr reg -- gie -- ret all --  mäch -- tig,
  %32
  Hal -- le -- lu -- ja!

  %34
  Das Kö -- nig -- reich der Welt ist fort -- an das Kö -- nig -- reich des Herrn und sei -- nes Christ, und sei -- nes Christ,

  %43
  und er re -- giert auf im -- mer und e -- wig, und er re -- giert auf im -- mer und e -- wig,
  %49
  und er re -- giert auf im -- mer und e -- wig, auf im -- mer und e -- wig,
  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,
  %60
  auf im -- mer und e -- wig, Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,
  auf im -- mer und e -- wig, Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,
  auf im -- mer und e -- wig, Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,
  %64
  auf im -- mer und e -- wig, Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,

  %67
  Herr der Herrn, der Wel -- ten Gott,
  %70
  und er re -- giert, und er __ re -- giert, und er re -- giert, auf im -- mer und e -- wig,

  %74
  Herr der Herrn, __ der Wel -- ten Gott, __
  %79
  und er re -- giert auf e -- wig, auf im -- mer und e -- wig,

  Herr der __ Herrn,  der Wel -- ten __ Gott,
  Herr der __ Herrn,  der Wel -- ten __ Gott,

  %85
  und er re -- giert auf im -- mer und e -- wig,
  auf im -- mer und e -- wif, auf im -- mer und e -- wif,

  Hal -- le -- lu -- ja, Hal -- le -- lu -- ja, Hal -- le -- lu -- ja, Hal -- le -- lu -- ja,
  Hal -- le -- lu -- ja!



}
Tenor = <<

  \context Voice = Tenor \TenorNotes
  \new Lyrics  \lyricsto Tenor  {  \TenorLyrics } %\set stanza = "English"
  \new Lyrics  \lyricsto Tenor  { \TenorGermanLyrics } %\set stanza = "German"
>>
