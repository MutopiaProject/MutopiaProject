\version "2.26.0"

% Bars 38 to 51, and 189 to 202 in the recapitulation
pianoDynamicsRf = {
  s1\rf |
  s1*2 |
  s1\p |
  s1\rf |
  s1*3 |
  s1\rf |
  s1*3 |
  s2\< s4 s4\! |
  s1\fp |
}

% Bars 74 to 77, and 225 to 228 in the recapitulation
pianoDynamicsSf = {
  s2\sf s2\sf |
  s1\sf |
  s2\sf s2\sf |
  s1\sf |
}

% Bars 92 to 95, and 243 to 246 in the recapitulation
pianoDynamicsFfPp = {
  s2. s4\ff |
  s1 |
  % Keeps the pp of bars 94 and 245 off the bar line
  s1-\tweak extra-spacing-width #'(-0.5 . 0) \pp |
  s2. s4\ff |
}

% Dynamics of the whole piano.  They print under the right hand and, in the
% MIDI, reach both hands.  Where the left hand has a mark of its own at the
% same time (bars 25, 27, 34, 159, 176, 178 and 257), the right hand's mark
% stays in pianoright, so that each hand keeps its own.
pianoDynamics = {
  \repeat volta 2 {
    s4\f s8 s8\p s2 |
    s2 s2\p |
    s1*7 |
    s2 s2\p |
    s4 s8 s8\f s2 |
    s4 s4\sf s2 |
    s1\p |
    s1*7 |
    s4 s2.\p |
    s1*8 |
    s2 s2\ff |
    s1*2 |
    % Keeps the pp of bar 33 off the bar line
    s1-\tweak extra-spacing-width #'(-0.5 . 0) \pp |
    s1*4 |
    \pianoDynamicsRf
    s1*22 |
    \pianoDynamicsSf
    s2\f s4\> s8 s8\! |
    s1\fp |
    s1*9 |
    s2..\< s8\! |
    s4\> s4\! s2\fp |
    s2.\< \tuplet 3/2 { s4 s8\! } |
    \pianoDynamicsFfPp
    s1 |
    s4 s2.\p |
    s1*4 |
    s4 s2.\pp |
    s1 |
  }
  \alternative {
    { s1 | }
    { s1 | }
  }
  s2 s2\p |
  s1*3 |
  s4 s8 s8\f s2 |
  s1\ff |
  s1 |
  s1\p |
  s1*3 |
  s1\< |
  s2\> s4 s8 s8\! |
  s1*2 |
  s1\p |
  s1*3 |
  s4 s8 s8\< s2 |
  \grace s8\> s2 s4 s8 s8\! |
  s1*6 |
  s4 s2.\cresc |
  s1\sfp |
  s1*8 |
  s2\< s4 s4\! |
  s4 s2\sf\> s4\! |
  s1\p |
  s1*4 |
  s4 s2.\pp |
  s1*6 |
  s2. s4\< |
  s2. s4\! |
  s1 |
  s1\f |
  s4\ff s8 s8\p s2 |
  s2 s2\p |
  s1*18 |
  s2 s2\ff |
  s1\fp |
  s1*2 |
  s1\rf |
  s1*3 |
  \pianoDynamicsRf
  s1*17 |
  s1\fp |
  s1*4 |
  \pianoDynamicsSf
  s2\f s2\> |
  s1\! |
  s1*8 |
  s1\< |
  s1 |
  s2\> s2\fp |
  s2.\cresc \tuplet 3/2 { s4 s8\! } |
  \pianoDynamicsFfPp
  s1 |
  s4 s2.\sfp |
  s1*6 |
  s1\rf |
  s1*7 |
  s2\sf s2\sf |
  s1\sf |
  s2\sf s2\sf |
  s1*2 |
  s4 s8 s8\p s2 |
  s1*2 |
  s2..\rf\< s8\! |
  s4 s2\> s8. s16\! |
  s1\p |
  s1*2 |
  s1\f |
  s1*2 |
  s4 s2.\sf |
  s1 |
  s4 s2.\p |
  s1*5 |
  % Keeps the pp of bar 287 off the bar line
  s1-\tweak extra-spacing-width #'(-0.5 . 0) \pp |
  s1*2 |
  % Keeps the pp of bar 290 off the bar line
  s1-\tweak extra-spacing-width #'(-0.5 . 0) \pp |
  s1 |
  s1\ff |
  s1*2 |
}
