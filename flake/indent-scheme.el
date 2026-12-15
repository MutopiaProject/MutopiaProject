;;; indent-scheme.el --- Formatter of the Scheme files  -*- lexical-binding: t -*-

;; Formatter of the Scheme files, which Emacs runs in batch mode, as Guix
;; indents its code with etc/indent-code.el.  It reindents each file named
;; on the command line with the rules of scheme-mode, replaces tabs with
;; spaces, removes trailing whitespace and the blank lines at the end, and
;; gives the file LF line endings and a final newline.  It keeps the line
;; breaks.  The rules below add the forms of Guile that scheme-mode does
;; not know, and align the elements of a quoted list, such as
;; '(100 99 1935), under the first one rather than under the second, as
;; for a call.

(require 'scheme)

(prefer-coding-system 'utf-8-unix)

;; Number of distinguished arguments of each form, which scheme-mode
;; indents further than the body
(dolist (rule '((call-with-input-file . 1)
                (call-with-output-file . 1)
                (call-with-output-string . 0)
                (catch . 1)
                (define-record-type . 1)
                (let*-values . 1)
                (let-values . 1)
                (match . 1)
                (match-lambda . 0)
                (match-lambda* . 0)
                (parameterize . 1)
                (receive . 2)
                (save-module-excursion . 0)
                (unless . 1)
                (when . 1)
                (with-input-from-file . 1)
                (with-output-to-file . 1)
                (with-output-to-string . 0)))
  (put (car rule) 'scheme-indent-function (cdr rule)))

(defun indent-scheme--quoted-list (_indent-point state)
  "Return the column of the first element of the quoted list in STATE.
Return nil if the innermost list that STATE describes is not quoted."
  (let ((open (nth 1 state)))
    (when (and open (eq (char-before open) ?'))
      (save-excursion
        (goto-char (1+ open))
        (current-column)))))

(advice-add 'scheme-indent-function :before-until #'indent-scheme--quoted-list)

(dolist (file command-line-args-left)
  (with-current-buffer (find-file-noselect file)
    (scheme-mode)
    (set-buffer-file-coding-system 'utf-8-unix)
    (setq indent-tabs-mode nil
          require-final-newline t)
    (untabify (point-min) (point-max))
    (indent-region (point-min) (point-max))
    (delete-trailing-whitespace)
    (save-buffer)))

(setq command-line-args-left nil)

;;; indent-scheme.el ends here
