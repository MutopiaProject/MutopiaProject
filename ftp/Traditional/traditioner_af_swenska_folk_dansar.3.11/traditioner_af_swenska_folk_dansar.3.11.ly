

\header {
  title = "Traditioner af Swenska Folk-Dansar"
  opus = \markup {
    \column  {
      \right-align  "3rd part, nr 11"
      \right-align "polska from Norrland, Sweden"
    }
  }
  source = "Traditioner af Swenska Folk-Dansar, 3rd part, 1815"



  enteredby = "Erik Sjölund"
  % mutopia headers.

  mutopiatitle = "Traditioner af Swenska Folk-Dansar, 3rd part, nr 11"

  mutopiacomposer = "Traditional"
  mutopiainstrument = "Piano"
  style = "Folk"
  license = "CC-BY-4.0"
  maintainer = "Erik Sjölund"
  maintainerEmail = "erik.sjolund@gmail.com"




  lastupdated = "2006-11-25"
  publishDate = "2006-12-01"
  mutopiaId = "869"
  tagline = \markup { \override #'(box-padding . 1.0) \override #'(baseline-skip . 2.7) \box \center-align { \small \line { Sheet music from \with-url #"http://www.MutopiaProject.org" \line { \teeny www. \hspace #-1.0 MutopiaProject \hspace #-1.0 \teeny .org \hspace #0.5 } • \hspace #0.5 \italic Free to download, with the \italic freedom to distribute, modify and perform. } \line { \small \line { Typeset using \with-url #"http://www.LilyPond.org" \line { \teeny www. \hspace #-1.0 LilyPond \hspace #-1.0 \teeny .org } by \maintainer \hspace #-1.0 . \hspace #0.5 Copyright © 2006. \hspace #0.5 Reference: \concat { \publishDate "/" \mutopiaId } } } \line { \teeny \line { Licensed under the Creative Commons Attribution 2.5 License, for details see: \hspace #-0.5 \with-url #"http://creativecommons.org/licenses/by/2.5" http://creativecommons.org/licenses/by/2.5 } } } }
}




\version "2.8.5"








global={
  \time 3/4
  \key c \minor
}

upper =  {
  \global
  \repeat volta 2 {
    <<
      {
        g'4 b' c'' |
        ees'' ees''8( d'') d''( c'') |
        g'4 b' c'' |
        ees''16( d'' c'' d'') c''2
      } \\ { g'2. g'4 f'4 es'4 g'2. f'4 es'2 }
    >>

  }
  \repeat volta 2 {

    <g' bes' ees'' g''>4 \arpeggio g''16( f'' ees'' f'') g''8 ees'' |
    <bes' ees'' g''>8. <bes' ees'' g''>16 <bes' d'' f''>8. <bes' d'' f''>16 <bes' ees'' g''>4 |
    g''8.( aes''16) f''8.( aes''16) g''8 ees'' |

    << {	ees'' [ ees'' ] \grace  g''16 f''8 [  ees''16 f'' ]  g''4  } \\ { c''8 c'' d''4 es''4 } >>
    ees''4 g''8.( ees''16) c''8 \staccato d'' \staccato |
    %10
    ees''4 ees''16( d'' c'' b') c''8 d'' |
    ees''4 g''8.( ees''16) c''8 \staccato d'' \staccato |
    ees''16( d'' c''  \staccato  b'  \staccato ) c''4 c' |
    ees'' g''8.( ees''16) c''8 \staccato d'' \staccato |
    ees''4 ees''16( d'' c'' b') c''8 d'' |
    %15
    ees''4 g''8.( ees''16) c''8 \staccato d'' \staccato |
    ees''16( d'' c'' \staccato b' \staccato) c''4 c'
  }



}

lower =  {
  \global \clef bass
  \repeat volta 2 {
    ees8( g <d f> g <c ees> g) |
    g,( g b, g c g) |
    ees( g <d f> g <c ees> g) |
    g,[  g ] c g,16 ees, c,4 |

  }
  \repeat volta 2 {

    ees8( bes, d bes, ees g ) |
    bes bes, bes bes, ees ees, |
    ees( bes, d bes, ees g) |
    aes aes, f f, ees ees, |
    c g ees g aes f( |
    %10
    g) g, f d ees b, |
    c g ees g aes f |

    % note: the original source is unclear about the rhythm in the next bar .... / Erik Sjolund
    g8 g, c8 c, ees, g, |
    c8 g ees g aes( f |
    g) g, f d ees b, |
    %15
    c g ees g aes f |
    g g, c4 c,
  }
}

dynamics = {
  \repeat volta 2 {

    s2.*4

  }
  \repeat volta 2 {
    s2.*12
  }
}



\score {
  \new PianoStaff \with{systemStartDelimiter = #'SystemStartBracket } <<
    \new Staff = "upper" \upper
    \new Dynamics = "dynamics" \dynamics
    \new Staff = "lower" <<
      \clef bass
      \lower
    >>
  >>

  \layout {
    \context {
      \type "Engraver_group"
      \name Dynamics
      \alias Voice % So that \cresc works, for example.
      \consists "Output_property_engraver"
      %      \override VerticalAxisGroup #'minimum-Y-extent = #'(-1 . 1)
      \consists "Piano_pedal_engraver"
      \consists "Script_engraver"
      \consists "Dynamic_engraver"
      \consists "Text_engraver"
      \override TextScript #'font-size = #2
      \override TextScript #'font-shape = #'italic

      \override DynamicText #'extra-offset = #'(0 . 2.5)
      \override Hairpin #'extra-offset = #'(0 . 2.5)


      \consists "Skip_event_swallow_translator"
      \consists "Axis_group_engraver"
    }
    \context {\Score \remove "Bar_number_engraver"}
    \context {
      \PianoStaff
      \accepts Dynamics
      \override VerticalAlignment #'forced-distance = #7
      \override SpanBar #'transparent = ##t

    }
  }
}




mididynamics = { \dynamics }
midiupper = { \upper }
midilower = { \lower }






\score {
  \unfoldRepeats
  \new PianoStaff <<
    \new Staff = "upper" <<  \midiupper  \mididynamics >>
    \new Staff = "lower" <<  \midilower  \mididynamics >>
  >>
  \midi {
    \context {
      \type "Performer_group"
      \name Dynamics
      \consists "Piano_pedal_performer"
    }
    \context {
      \PianoStaff
      \accepts Dynamics
    }
    \tempo 4=100
  }
}
