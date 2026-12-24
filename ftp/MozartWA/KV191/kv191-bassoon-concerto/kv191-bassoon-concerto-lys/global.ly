\version "2.26.0"
globala = {
  \set Score.skipBars = ##t
  \accidentalStyle modern
  \override MultiMeasureRest.expand-limit = 1
  \override Score.RehearsalMark.padding = #3
  \override Score.RehearsalMark.self-alignment-X = #left
  \override Score.RehearsalMark.break-align-symbols = #'(time-signature)
  \mark \markup {\override #'(baseline-skip . 3) \column { "Allegro" \small TUTTI }}
}
globalb = {
  \set Score.skipBars = ##t
  \accidentalStyle modern
  \override MultiMeasureRest.expand-limit = 1
  \override Score.RehearsalMark.self-alignment-X = #left
  \override Score.RehearsalMark.padding = #4  \override Score.RehearsalMark.break-align-symbols = #'(time-signature)
  \mark \markup {\override #'(baseline-skip . 3) \column { "Andante ma Adagio" \small TUTTI }}
}
globalc = {
  \set Score.skipBars = ##t
  \accidentalStyle modern
  \override MultiMeasureRest.expand-limit = 1 \override Score.RehearsalMark.self-alignment-X = #left
  \override Score.RehearsalMark.padding = #3  \override Score.RehearsalMark.break-align-symbols = #'(time-signature)
  \mark \markup {\override #'(baseline-skip . 3) \column { Rondo \fontsize #-1 "Tempo di Menuetto" \small TUTTI }}
}
