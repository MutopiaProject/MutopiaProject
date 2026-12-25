\version "2.26.0"

\relative d' {
  \repeat volta 2 {
    s8. | % 0
    s1*15 | % 15
    % Without this override, the head of the last B touches the stem of the
    % D above it.
    s2 s16 d16 h8 ~ \once \override NoteColumn.force-hshift = #-1.3 h16
  }
}
