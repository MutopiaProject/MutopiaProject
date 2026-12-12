%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Per-score tweaks
%%
%% \scoreInit inserts the music variable named after the current
%% score directory (for example AAAouverture), if one is defined.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

scoreInit = 
#(define-music-function () ()
   (let ((tweak-music (ly:parser-lookup (string->symbol (*current-piece*)))))
     (if (ly:music? tweak-music)
         tweak-music
         (make-music 'SequentialMusic))))
