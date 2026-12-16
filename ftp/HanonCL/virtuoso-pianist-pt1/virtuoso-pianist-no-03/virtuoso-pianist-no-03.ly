% SPDX-License-Identifier: CC-BY-SA-4.0
% Engraved by Treble from various public domain editions.
% https://creativecommons.org/licenses/by-sa/4.0/
\version "2.26.0"
\language "english"
#(set-global-staff-size 19)


trebleFooter = \markup \column {
  \fill-line { \line { "Engraved by Treble |" \with-url #"https://treble-app.com" "treble-app.com" } }
  \fill-line { "Creative Commons Attribution-ShareAlike 4.0" }
}

\paper {
  oddFooterMarkup = \trebleFooter
  evenFooterMarkup = \trebleFooter
  top-margin = 12\mm
  bottom-margin = 12\mm
  left-margin = 15\mm
  right-margin = 15\mm
  indent = 0
  ragged-bottom = ##f
  system-system-spacing.basic-distance = #13
}

\layout {
  \context { \Voice \override Fingering.add-stem-support = ##t }
  \context { \Voice \override VoiceFollower.thickness = #1.5 }
}

% Register choices are encoded in the staff positions and clef/ottava markings.
% Written repeat declaration: measures 1–28 repeat twice; 29 follows; no alternate endings
\header {
  title = "The Virtuoso Pianist — Exercise No. 3"
  composer = "Charles-Louis Hanon"
  subtitle = ""
  mutopiatitle = "The Virtuoso Pianist (Part I), Exercise No. 3"
  mutopiacomposer = "HanonCL"
  mutopiainstrument = "Piano"
  date = "1873"
  style = "Technique"
  source = "Various public domain editions"
  license = "CC-BY-SA-4.0"
  maintainer = "Treble"
  maintainerEmail = "hello (at) treble-app.com"
  maintainerWeb = "https://treble-app.com"
  moreInfo = "Standalone Treble engraving of Hanon’s exercise, prepared for independent practice."
  tagline = ##f
}

routeABody = \absolute {
  % encoding route: routeA
  % 1.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16-1
  % 1.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-2
  % 1.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-5
  % 1.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-4
  % 1.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-3
  % 1.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-2
  % 1.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-3
  % 1.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-4
  % 2.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16-1
  % 2.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-2
  % 2.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16-5
  % 2.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-4
  % 2.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-3
  % 2.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-2
  % 2.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 2.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 3.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-1
  % 3.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-2
  % 3.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16-5
  % 3.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 3.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 3.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 3.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 3.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 4.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-1
  % 4.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-2
  % 4.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16-5
  % 4.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 4.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 4.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 4.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 4.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  \clef treble % explicit V2 clef change at 5.R.1
  % 5.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g16-1
  % 5.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b16-2
  % 5.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16-5
  % 5.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 5.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16
  % 5.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b16
  % 5.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16
  % 5.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 6.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a16-1
  % 6.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16-2
  % 6.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16-5
  % 6.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 6.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 6.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16
  % 6.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 6.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 7.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b16-1
  % 7.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16-2
  % 7.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16-5
  % 7.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 7.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 7.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 7.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 7.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 8.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16-1
  % 8.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16-2
  % 8.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16-5
  % 8.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 8.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 8.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 8.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 8.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 9.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16-1
  % 9.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16-2
  % 9.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 9.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 9.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 9.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 9.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 9.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 10.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16-1
  % 10.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16-2
  % 10.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16
  % 10.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 10.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 10.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 10.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 10.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 11.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16-1
  % 11.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16-2
  % 11.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16
  % 11.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16
  % 11.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 11.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 11.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 11.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16
  % 12.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16-1
  % 12.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16-2
  % 12.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e''16
  % 12.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16
  % 12.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16
  % 12.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 12.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16
  % 12.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16
  % 13.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16-1
  % 13.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16-2
  % 13.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f''16
  % 13.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e''16
  % 13.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16
  % 13.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16
  % 13.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16
  % 13.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e''16
  % 14.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16-1
  % 14.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16-2
  % 14.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g''16
  % 14.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f''16
  % 14.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e''16
  % 14.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16
  % 14.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e''16
  % 14.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f''16
  \bar "||" % measure 14
  % 15.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g''16-5
  % 15.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16-2
  % 15.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16-1
  % 15.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16-2
  % 15.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16-3
  % 15.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e''16-4
  % 15.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16-3
  % 15.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16-2
  % 16.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f''16-5
  % 16.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16-2
  % 16.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16-1
  % 16.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 16.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16
  % 16.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16
  % 16.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16
  % 16.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 17.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e''16-5
  % 17.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16-2
  % 17.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16-1
  % 17.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 17.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 17.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16
  % 17.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 17.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 18.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d''16-5
  % 18.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16-2
  % 18.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16-1
  % 18.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 18.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 18.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16
  % 18.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 18.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 19.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c''16-5
  % 19.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16-2
  % 19.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16-1
  % 19.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 19.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 19.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16
  % 19.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 19.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 20.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b'16-5
  % 20.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16-2
  % 20.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16-1
  % 20.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 20.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 20.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16
  % 20.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 20.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 21.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a'16-5
  % 21.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16-2
  % 21.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16
  % 21.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 21.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 21.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16
  % 21.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 21.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 22.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  g'16-5
  % 22.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16-2
  % 22.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b16
  % 22.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16
  % 22.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 22.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  e'16
  % 22.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 22.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16
  % 23.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  f'16-5
  % 23.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16-2
  % 23.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  a16
  % 23.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b16
  % 23.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16
  % 23.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  d'16
  % 23.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  c'16
  % 23.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #-6
  \oneVoice
  b16
  \clef bass % explicit V2 clef change at 24.R.1
  % 24.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e'16-5
  % 24.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16-2
  % 24.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 24.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 24.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 24.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 24.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 24.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 25.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16-5
  % 25.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-2
  % 25.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 25.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 25.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 25.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 25.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 25.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 26.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16-5
  % 26.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-2
  % 26.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 26.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 26.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 26.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 26.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 26.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 27.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16-5
  % 27.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-2
  % 27.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 27.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 27.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 27.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 27.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 27.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 28.R.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-5
  % 28.R.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-2
  % 28.R.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 28.R.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 28.R.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 28.R.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 28.R.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 28.R.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  \bar ":|." % measure 28
}

routeAEnd = \absolute {
  % 29.R.1 | note | onset=0/1 duration=1/2
  \set Voice.middleCPosition = #6
  \oneVoice
  c2
  \bar "|." % measure 29
}

routeA = { \routeABody \routeAEnd }
routeBBody = \absolute {
  % encoding route: routeB
  % 1.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c,16-5
  % 1.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e,16-3
  % 1.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16-1
  % 1.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16-2
  % 1.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16-3
  % 1.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e,16-4
  % 1.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16-3
  % 1.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16-2
  % 2.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d,16-5
  % 2.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16-3
  % 2.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16-1
  % 2.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16-2
  % 2.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16-3
  % 2.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16-4
  % 2.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16
  % 2.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 3.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e,16-5
  % 3.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16-3
  % 3.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16-1
  % 3.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 3.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 3.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16
  % 3.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 3.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 4.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16-5
  % 4.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16-3
  % 4.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16-1
  % 4.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 4.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 4.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 4.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 4.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 5.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16-5
  % 5.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16-3
  % 5.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-1
  % 5.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 5.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 5.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 5.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 5.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 6.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16-5
  % 6.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16-3
  % 6.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-1
  % 6.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 6.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 6.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 6.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 6.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 7.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16-5
  % 7.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16-3
  % 7.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-1
  % 7.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 7.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 7.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 7.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 7.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 8.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16-5
  % 8.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-3
  % 8.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-1
  % 8.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 8.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 8.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 8.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 8.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 9.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16-5
  % 9.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-3
  % 9.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 9.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 9.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 9.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 9.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 9.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 10.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-5
  % 10.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-3
  % 10.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 10.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 10.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 10.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 10.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 10.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 11.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-5
  % 11.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-3
  % 11.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16
  % 11.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 11.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 11.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 11.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 11.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 12.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-5
  % 12.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16-3
  % 12.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e'16
  % 12.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16
  % 12.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 12.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 12.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 12.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16
  % 13.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-5
  % 13.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16-3
  % 13.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f'16
  % 13.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e'16
  % 13.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16
  % 13.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 13.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16
  % 13.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e'16
  % 14.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16-5
  % 14.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16-3
  % 14.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g'16
  % 14.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f'16
  % 14.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e'16
  % 14.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16
  % 14.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e'16
  % 14.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f'16
  \bar "||" % measure 14
  % 15.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g'16-1
  % 15.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16-3
  % 15.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16-5
  % 15.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16-4
  % 15.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16-3
  % 15.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e'16-2
  % 15.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16-3
  % 15.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16-4
  % 16.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f'16-1
  % 16.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16-3
  % 16.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-5
  % 16.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 16.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 16.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16
  % 16.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 16.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 17.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e'16-1
  % 17.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16-3
  % 17.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-5
  % 17.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 17.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 17.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16
  % 17.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 17.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 18.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d'16-1
  % 18.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-3
  % 18.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-5
  % 18.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 18.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 18.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16
  % 18.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 18.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 19.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c'16-1
  % 19.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-3
  % 19.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-5
  % 19.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 19.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 19.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16
  % 19.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 19.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 20.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b16-1
  % 20.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-3
  % 20.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 20.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 20.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 20.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16
  % 20.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 20.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 21.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a16-1
  % 21.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-3
  % 21.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 21.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 21.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 21.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16
  % 21.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 21.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 22.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g16-1
  % 22.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16-3
  % 22.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 22.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 22.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 22.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16
  % 22.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 22.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 23.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f16-1
  % 23.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16-3
  % 23.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 23.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 23.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 23.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16
  % 23.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 23.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 24.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e16-1
  % 24.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16-3
  % 24.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16
  % 24.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 24.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 24.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16
  % 24.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 24.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 25.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d16-1
  % 25.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16-3
  % 25.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16
  % 25.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16
  % 25.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 25.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16
  % 25.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 25.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16
  % 26.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c16-1
  % 26.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16-3
  % 26.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e,16
  % 26.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16
  % 26.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16
  % 26.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16
  % 26.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16
  % 26.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16
  % 27.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  b,16-1
  % 27.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16-3
  % 27.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d,16
  % 27.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e,16
  % 27.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16
  % 27.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  g,16
  % 27.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16
  % 27.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e,16
  % 28.L.1 | note | onset=0/1 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  a,16-1
  % 28.L.2 | note | onset=1/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e,16-3
  % 28.L.3 | note | onset=1/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  c,16
  % 28.L.4 | note | onset=3/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d,16
  % 28.L.5 | note | onset=1/4 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e,16
  % 28.L.6 | note | onset=5/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  f,16
  % 28.L.7 | note | onset=3/8 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  e,16
  % 28.L.8 | note | onset=7/16 duration=1/16
  \set Voice.middleCPosition = #6
  \oneVoice
  d,16
}

routeBEnd = \absolute {
  % 29.L.1 | note | onset=0/1 duration=1/2
  \set Voice.middleCPosition = #6
  \oneVoice
  c,2
  \bar "|." % measure 29
}

routeB = { \routeBBody \routeBEnd }

sharedDirectionsBody = {
  % Score-level direction timeline; terminal pedal anchors add no main-time pitch.
  s2 % m1 0/1..1/2
  s2 % m2 0/1..1/2
  s2 % m3 0/1..1/2
  s2 % m4 0/1..1/2
  s2 % m5 0/1..1/2
  s2 % m6 0/1..1/2
  s2 % m7 0/1..1/2
  s2 % m8 0/1..1/2
  s2 % m9 0/1..1/2
  s2 % m10 0/1..1/2
  s2 % m11 0/1..1/2
  s2 % m12 0/1..1/2
  s2 % m13 0/1..1/2
  s2 % m14 0/1..1/2
  \bar "||" % measure 14
  s2 % m15 0/1..1/2
  s2 % m16 0/1..1/2
  s2 % m17 0/1..1/2
  s2 % m18 0/1..1/2
  s2 % m19 0/1..1/2
  s2 % m20 0/1..1/2
  s2 % m21 0/1..1/2
  s2 % m22 0/1..1/2
  s2 % m23 0/1..1/2
  s2 % m24 0/1..1/2
  s2 % m25 0/1..1/2
  s2 % m26 0/1..1/2
  s2 % m27 0/1..1/2
  s2 % m28 0/1..1/2
}

sharedDirectionsEnd = {
  s2 % m29 0/1..1/2
  \bar "|." % measure 29
}

sharedDirections = { \sharedDirectionsBody \sharedDirectionsEnd }




\book {
  % Main timed piano score follows the metadata and optional guide.
  \score { \new PianoStaff <<
    \new Staff = "R" {
      \clef bass
      \key c \major
      \time 2/4
      <<
        \new Voice = "routeA" \routeA
      >>
    }
    \new Staff = "L" {
      \clef bass
      \key c \major
      <<
        \new Voice = "routeB" \routeB
      >>
    }
    \new Dynamics = "scoreDirections" \sharedDirections
  >> \layout { } }
  % MIDI unfolds the printed repeat and then plays the final measure.
  \score { \new PianoStaff <<
    \new Staff { \clef bass \key c \major \time 2/4
      \repeat unfold 2 { \ottava #0 \routeABody } \routeAEnd }
    \new Staff { \clef bass \key c \major
      \repeat unfold 2 { \ottava #0 \routeBBody } \routeBEnd }
    \new Dynamics { \repeat unfold 2 { \sharedDirectionsBody } \sharedDirectionsEnd }
  >> \midi { \tempo 4 = 108 } }
}
