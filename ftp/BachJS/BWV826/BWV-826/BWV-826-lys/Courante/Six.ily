\version "2.26.0"

\relative g, {
  \repeat volta 2 {
    s8 | % 0
    s1.*11 | % 11
    % Without this shape, the stem of the half-note D above touches this
    % tie.
    g2.-\shape #'((0 . 0) (0 . -0.4) (0 . -0.4) (0 . 0)) ~ g2 s8
  }
  \repeat volta 2 {
    s8 | % 12
    s1.*11 | % 23
    c,2. ~ c2\fermata
  }
}
