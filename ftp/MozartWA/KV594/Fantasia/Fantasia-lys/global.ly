\version "2.6.0"
\include "deutsch.ly"

\header {
  title = "Fantasia"
  opus = "KV 594"
  composer = "Wolfgang Amadeus Mozart (1756-1791)"
  lastupdated = "2005-07-24"
  date = "1790"
  source = "Edition Peters 7241"
  style = "classical"
  license = "CC0-1.0"
  enteredby="Felix Braun"
  mutopiamaintainer="BraunF"
  maintainerEmail="Felix.Braun@mail.McGill.ca"

  mutopiacomposer = "MozartWA"
  mutopiainstrument = "Piano Duet"
  mutopiaopus = "KV594"

  publishDate = "2005-07-25"
  mutopiaId = "570"
}

adagio = { \key f \minor \time 3/4 \tempo 4=74}
allegro = { \key f \major \time 4/4 \tempo 4=116}

dudel = {e16[ f e f]}
dodil = {f16[ g f g]}
dildo = {as16[ g as g]}
duldo = {a[ g a g]}
daldo = {as16[ g as f]}
deldu = {g16[ f g f]}
deldo = {g16[ f g e]}
doldo = {g16[ f g es]}
ddudel = { \dudel \deldu }
ddodel = { \dudel \deldo }
ddaldo = { \dodil \daldo }
ddodil = { \dodil \duldo }

secondoIntro = \relative c { f4( as c) | e,( g c) | es,!( ges c) | d,( f b)}
