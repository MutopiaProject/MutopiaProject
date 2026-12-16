\version "2.26.0"

\header {
  title = "String Quartet No. 20 in D major"
  subtitle = "“Hoffmeister”"
  composer = "Wolfgang Amadeus Mozart"
  opus = "KV 499"
  mutopiatitle = "String Quartet No. 20 in D major, \"Hoffmeister\""
  mutopiacomposer = "MozartWA"
  mutopiaopus = "KV 499"
  mutopiainstrument = "String Quartet: Two Violins, Viola, Cello"
  date = "1786"
  source = "Mozarts Werke, Serie 14, No. 20 (Breitkopf & Härtel, 1882)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Yiyu Zhou"
  moreInfo = "Movement I, bar 128, violin II and viola: the f, printed in parentheses in the source, is set without them.  Movement I, bar 130: the dim. after calando, printed in parentheses in the source, is set without them.  Movement IV, bars 95 and 274, violin I: the missing natural on the third note is added."
}

% Turn with a sharp below it
turnSharp = \markup \override #'(baseline-skip . 1.8) \center-column { \musicglyph "scripts.turn" \teeny \sharp }

\include "global-i.ily"
\include "violin1-i.ily"
\include "violin2-i.ily"
\include "viola-i.ily"
\include "cello-i.ily"

\include "global-ii.ily"
\include "violin1-ii.ily"
\include "violin2-ii.ily"
\include "viola-ii.ily"
\include "cello-ii.ily"

\include "global-iii.ily"
\include "violin1-iii.ily"
\include "violin2-iii.ily"
\include "viola-iii.ily"
\include "cello-iii.ily"

\include "global-iv.ily"
\include "violin1-iv.ily"
\include "violin2-iv.ily"
\include "viola-iv.ily"
\include "cello-iv.ily"

% Four staves of one movement
quartet =
#(define-music-function (global violinOne violinTwo viola cello)
   (ly:music? ly:music? ly:music? ly:music? ly:music?)
   #{
     \new StaffGroup <<
       \new Staff \with {
         instrumentName = "Violino I"
         midiInstrument = "violin"
       } << #global #violinOne >>
       \new Staff \with {
         instrumentName = "Violino II"
         midiInstrument = "violin"
       } << #global #violinTwo >>
       \new Staff \with {
         instrumentName = "Viola"
         midiInstrument = "viola"
       } << #global #viola >>
       \new Staff \with {
         instrumentName = "Violoncello"
         midiInstrument = "cello"
       } << #global #cello >>
     >>
   #})

% One staff of one movement, for the parts
part =
#(define-music-function (global music) (ly:music? ly:music?)
   #{
     \new Staff \compressMMRests << #global #music >>
   #})
