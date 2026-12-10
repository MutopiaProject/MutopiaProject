\version "2.26.0"

#(define-syntax-rule (whenscore stmt stmt* ...)
   (if (and (defined? 'score-type) (string=? score-type "score"))
       (begin stmt stmt* ...)))
