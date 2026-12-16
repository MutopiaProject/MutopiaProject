%%% -*- Mode: scheme -*-

#(use-modules (ice-9 format))
#(define gen-unique-context
   ;; Generate a uniqueSchemeContextXX symbol, that may be (hopefully) unique.
   (let ((var-idx -1))
     (lambda ()
       (set! var-idx (1+ var-idx))
       (string->symbol
        (format #f "uniqueSchemeContext~a"
                (list->string (map (lambda (chr)
                                     (integer->char (+ (char->integer #\a)
                                                       (- (char->integer chr)
                                                          (char->integer #\0)))))
                                   (string->list (number->string var-idx)))))))))

withLyrics =
#(define-music-function (music lyrics) (ly:music? ly:music?)
   (let ((name (symbol->string (gen-unique-context))))
     #{  <<
       \context Voice = $name <<
         \set Voice . autoBeaming = ##f
         $music
       >>
       \new Lyrics \lyricsto $name { $lyrics }
     >> #}))

newHaraKiriStaff =
#(define-music-function (music) (ly:music?)
   (make-music
    'ContextSpeccedMusic
    'create-new #t
    'property-operations '((push VerticalAxisGroup #t remove-empty)
                           (push VerticalAxisGroup #f remove-first)
                           (push Beam () auto-knee-gap))
    'context-type 'Staff
    'element music))

newHaraKiriStaffB =
#(define-music-function (music) (ly:music?)
   (make-music
    'ContextSpeccedMusic
    'create-new #t
    'property-operations '((push VerticalAxisGroup #t remove-empty)
                           (push VerticalAxisGroup #t remove-first)
                           (push Beam () auto-knee-gap)
                           (remove "Instrument_name_engraver"))
    'context-type 'Staff
    'element music))
