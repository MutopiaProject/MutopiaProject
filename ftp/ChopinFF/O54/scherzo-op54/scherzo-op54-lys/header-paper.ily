%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....
\version "2.26.0"

#(set-global-staff-size 18)

\header {
  title = "Scherzo No. 4"
  composer = "Frédéric Chopin"
  opus = "Opus 54"
  maintainer = "Knute Snortum"
  maintainerEmail = "knute (at) snortum (dot) net"
  source = "G. Schirmer, New York, 1882 (ed. Theodor Kullak; plate S. 7294 (8))"
  % source URL:
  % https://s9.imslp.org/files/imglnks/usimg/5/53/IMSLP142732-PMLP02357-FChopin_Scherzo_No.4,_Op.54_KullakEd.pdf
  mutopiatitle = "Scherzo No. 4"
  mutopiaopus = "Op. 54"
  mutopiacomposer = "ChopinFF"
  mutopiainstrument = "Piano"
  style = "Romantic"
  license = "Creative Commons Attribution-ShareAlike 4.0"
}

\paper {
  ragged-right = ##f
  ragged-last-bottom = ##f
  min-systems-per-page = 5

  system-system-spacing =
    #'((basic-distance . 8) 
       (minimum-distance . 4)
       (padding . 2)
       (stretchability . 60)) % defaults: 12, 8, 1, 60

  last-bottom-spacing = 
    #'((basic-distance . 6)
       (minimum-distance . 4)
       (padding . 3)
       (stretchability . 30)) % defaults 1, 0, 1, 30
    
  top-system-spacing.minimum-distance = 10
    
  % #(set-paper-size "letter")
  
  two-sided = ##t
  inner-margin = 12\mm
  outer-margin = 8\mm
  
  print-all-headers = ##f
}

\layout {
  \context {
    \Score
    \omit BarNumber
    \override Slur.details.free-head-distance = 0.75
  }
  \context {
    \Voice
    \override Tie.minimum-length = 2.5
  }
  % Helps keep dynamics from intersecting the span bar line.
  \context { 
    \Dynamics
    \consists Pure_from_neighbor_engraver
    \remove Bar_engraver
  }
}

\midi {
  \context {
    \Score
    midiMinimumVolume = #0.20
    midiMaximumVolume = #0.99
  }
}
