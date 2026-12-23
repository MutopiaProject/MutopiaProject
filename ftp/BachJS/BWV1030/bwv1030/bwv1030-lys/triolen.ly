showBrackets = {
  \override TupletBracket #'bracket-visibility = ##t
}

hideBrackets = {
  \override TupletBracket #'bracket-visibility = ##f
}

showTripletNumber = {
  \set tupletNumberFormatFunction = #denominator-tuplet-formatter
}

hideTripletNumber = {
  \set tupletNumberFormatFunction = #'()
}
