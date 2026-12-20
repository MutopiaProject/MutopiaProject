

\header {
  title = "Traditioner af Swenska Folk-Dansar"
  opus = \markup {
    \column  {
      \right-align  "1st part, nr 7"
      \right-align "polska from Västergötland, Sweden"
    }
  }
  source = "Traditioner af Swenska Folk-Dansar, 1st part, 1814"



  enteredby = "Erik Sjölund"
  % mutopia headers.

  mutopiatitle = "Traditioner af Swenska Folk-Dansar, 1st part, nr 7"

  mutopiacomposer = "Traditional"
  mutopiainstrument = "Piano"
  style = "Folk"
  license = "CC-BY-4.0"
  maintainer = "Erik Sjölund"
  maintainerEmail = "erik.sjolund@gmail.com"




  lastupdated = "2006-11-25"
  publishDate = "2006-12-01"
  mutopiaId = "829"
  tagline = \markup { \override #'(box-padding . 1.0) \override #'(baseline-skip . 2.7) \box \center-align { \small \line { Sheet music from \with-url #"http://www.MutopiaProject.org" \line { \teeny www. \hspace #-1.0 MutopiaProject \hspace #-1.0 \teeny .org \hspace #0.5 } • \hspace #0.5 \italic Free to download, with the \italic freedom to distribute, modify and perform. } \line { \small \line { Typeset using \with-url #"http://www.LilyPond.org" \line { \teeny www. \hspace #-1.0 LilyPond \hspace #-1.0 \teeny .org } by \maintainer \hspace #-1.0 . \hspace #0.5 Copyright © 2006. \hspace #0.5 Reference: \concat { \publishDate "/" \mutopiaId } } } \line { \teeny \line { Licensed under the Creative Commons Attribution 2.5 License, for details see: \hspace #-0.5 \with-url #"http://creativecommons.org/licenses/by/2.5" http://creativecommons.org/licenses/by/2.5 } } } }
}




\version "2.8.5"








global={
  \time 3/4
  \key g \minor
}

upper =  {
  \global
  \repeat volta 2 {
    g'8. a'16 bes'8. a'16 g'8. a'16 |
    <g' bes'>8. <a' c''>16 <bes' d''>4 bes'8. c''16 |
    d''8 ees'' f'' g'' f'' ees'' |
    <e' cis''>4 <d' d''>2 |

  }

  \repeat volta 2 {
    << {	d''8.( ees''16) f''4 ees''} \\ { f'2. } >>   |
    << {	c''8.( ees''16) d''4 bes' } \\ { f'2. } >> |
    <bes' d''>8.( <c'' ees''>16) <d'' f''>4 <c'' ees''> |
    <a' c''>8.( <c'' ees''>16) <bes' d''>4 bes'8( c'') |
    d''16( ees'' d'' bes') g'4 bes'8( a') |

    <c' fis'>4 <bes g'>2

  }
}

lower =  {
  \global \clef bass
  \repeat volta 2 {
    <g, g>8. <g, g>16 <g, g>8. <g, g>16 <g, g>8. <g, g>16 |
    <g, g>8. <g, g>16 <g, g>4 <g, g> |
    <f, f>8 <ees, ees> <d, d>4 <g, g> |
    <a, a> <d, d>2 |

  }
  \repeat volta 2 {
    bes8.( c'16) d'4 c' |
    a8.( c'16) bes4 d' |
    f8.( ees16) d4 ees |
    f bes, g,8( a, |
    bes,4) ees8 ees c4 |
    d <g, g>2

  }
}

dynamics = {
  \repeat volta 2 {
    s4 \ff s4 s4
    s4 s4 s4 \p
    s2.*2
  }
  \repeat volta 2 {
    s4 \p  s4  _\markup {  \italic \small "dolce" \null  } s4


    s2.*2
    s4  s4 s4 \f
    s2.*2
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
