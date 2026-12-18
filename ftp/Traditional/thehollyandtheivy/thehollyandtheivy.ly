\version "2.7.24"

\header{
  title = "The Holly and the Ivy"
  subtitle = ""
  piece = ""
  instrument = ""
  composer = "Druidic (Celtic?) Traditional"
  license = "CC0-1.0"
  source = "http://www.hymnsandcarolsofchristmas.com/Hymns_and_Carols/holly_and_the_ivy.htm"
  opus = ""
  lastupdated = "2005-12-12"
  enteredby = "Geoffrey Lehr"
  maintainer = "Geoffrey Lehr"
  maintainerEmail = "jademystery@hotmail.com"

  mutopiatitle = "Holly and the Ivy, The"
  mutopiacomposer = "Traditional"
  mutopiainstrument = "Voice"
  style="Song"

  publishDate = "2005-12-23"
  mutopiaId = "644"
}



global = {
  \key f \major
  \time 3/4
}

soprano =  \relative c' {
  \partial 4
  f4 |
  f8 f f4 d' | % 1
  c a4. f8 |
  f8 f f4 d' | % 3
  c2 c8( bes) |
  a8 g f4 a8 a | % 5
  d,8 d c4 f8 (g) |
  a bes a4 g | % 7
  f2

  % Chorus

  f4 |
  f8 f f4 d' | % 9
  c a4. f8 |
  f8 f f4 d' | % 11
  c2 c8( bes) |
  a8 g f4 a4 | % 13
  d,8 d c4 f8 (g) |
  a bes a4 g | % 15
  f2
}

Refrain = \lyricmode
{
  The ri -- sing of the sun,
  and the runn -- ing of the deer;
  The play -- ing of the merr -- y pipes,
  Sweet sing -- ing in good cheer.
}


VerseI = \lyricmode
{
  The Hol -- ly and the I -- vy
  when they are both full grown,
  Of all the trees that are in the wood,
  the Hol -- ly bears the crown.

  \Refrain
}

\score {
  {
    <<
      \context Voice = Vone {
        \global
        \clef treble
        \soprano
        \bar ":|"
      }

      \lyricsto Vone \new Lyrics { \VerseI }
    >>
  }
  \layout {}
  \midi{ \tempo 4 = 120  }
}
