;;; indent-scheme.el --- Formatter of the Scheme files  -*- lexical-binding: t -*-

;; Formatter of the Scheme files, which Emacs runs in batch mode, as Guix
;; indents its code with etc/indent-code.el.  It reindents each file named
;; on the command line with the rules of scheme-mode, replaces tabs with
;; spaces and removes trailing whitespace and carriage returns, both
;; outside strings and keeping a space or a tab after #\, which is a
;; character of Scheme, removes the blank lines at the end, and gives the
;; file LF line endings and a final newline.  It keeps the line breaks.
;; The rules below add the forms of Guile that scheme-mode does not know,
;; and align the elements of a quoted list, such as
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

(defun indent-scheme--outside-strings (regexp function)
  "Call FUNCTION with the bounds of each match of REGEXP outside strings.
Search from the end of the buffer, so that FUNCTION may change the text
that it is given."
  (save-excursion
    (goto-char (point-max))
    (while (re-search-backward regexp nil t)
      (let ((start (match-beginning 0))
            (end (match-end 0)))
        (unless (nth 3 (syntax-ppss start))
          (funcall function start end))))))

(defun indent-scheme--after-character-p (start)
  "Return non-nil if #\\ comes before START, making a character."
  (and (>= (- start (point-min)) 2)
       (string= (buffer-substring (- start 2) start) "#\\")))

(defun indent-scheme--untabify (start end)
  "Replace the tab from START to END with spaces.
Keep a tab after #\\, which is the tab character of Scheme."
  (unless (indent-scheme--after-character-p start)
    (untabify start end)))

(defun indent-scheme--trim (start end)
  "Delete the whitespace from START to END at the end of a line.
Keep a space or a tab after #\\, which is a character of Scheme."
  (delete-region (if (and (memq (char-after start) '(?\s ?\t))
                          (indent-scheme--after-character-p start))
                     (1+ start)
                   start)
                 end))

(dolist (file command-line-args-left)
  (with-current-buffer (find-file-noselect file)
    (scheme-mode)
    (set-buffer-file-coding-system 'utf-8-unix)
    (setq indent-tabs-mode nil
          require-final-newline t)
    (indent-scheme--outside-strings "\t" #'indent-scheme--untabify)
    (indent-region (point-min) (point-max))
    (indent-scheme--outside-strings "[ \t\r]+$" #'indent-scheme--trim)
    (goto-char (point-max))
    (skip-chars-backward " \t\n")
    ;; Keep a space, a tab, or a newline after #\ at the end
    (when (indent-scheme--after-character-p (point))
      (forward-char))
    (delete-region (point) (point-max))
    (save-buffer)))

(setq command-line-args-left nil)

;;; indent-scheme.el ends here
