;;; format-texinfo.el --- Formatter of the Texinfo files  -*- lexical-binding: t -*-

;; Formatter of the Texinfo files, which Emacs runs in batch mode.  It
;; fills each paragraph of each file named on the command line to 72
;; columns, as in the manuals of GNU Emacs and glibc, with the fill that
;; M-q runs in texinfo-mode.  The fill puts two spaces after a sentence
;; that ends with two spaces or at the end of a line, so it does not end a
;; line after a word such as @samp{cresc.} that is followed by one space.
;; It also removes trailing whitespace and the blank lines at the end, and
;; gives the file LF line endings and a final newline.
;;
;; The fill of Emacs joins every line of a paragraph, so this file finds
;; the lines that it must not join: the lines of an environment such as
;; example, the lines that begin with an @-command without braces, the
;; lines that call a macro that the file defines, since it does not expand
;; macros, the lines with @image, @verb, or a comment after text, and the
;; lines that continue one of these after an @ at the end of a line or
;; inside braces that it opens.  A paragraph also ends where its
;; indentation changes, after @*, which breaks the line in the output as
;; well, and after an @ at the end of a line, which stays there.

(require 'cl-lib)
(require 'texinfo)

(prefer-coding-system 'utf-8-unix)

;; Results that do not depend on the local variables of a file
(setq enable-local-variables nil)

;; No backup files beside the files that it formats, which vc leaves out
;; only for files that Git tracks
(setq make-backup-files nil)

(defconst format-texinfo-kept
  (concat "\\`"
          (regexp-opt '("detailmenu" "direntry" "display" "displaymath"
                        "docbook" "example" "flushleft" "flushright" "format"
                        "html" "ignore" "latex" "linemacro" "lisp" "macro"
                        "menu" "multitable" "rmacro" "smalldisplay"
                        "smallexample" "smallformat" "smalllisp" "tex"
                        "titlepage" "verbatim" "xml"))
          "\\'")
  "Names of the environments whose line breaks are kept.")

(defconst format-texinfo-command
  "@[[:alpha:]]+\\(?:[^[:alpha:]{]\\|$\\)"
  "Pattern of an @-command without braces.")

(defconst format-texinfo-odd-at
  "\\(?:^\\|[^@]\\)\\(?:@@\\)*@"
  "Pattern of text that ends with an @ that starts a command.")

(defconst format-texinfo-fixed
  (concat "[ \t]*" format-texinfo-command
          "\\|\\\\input"
          "\\|.*@\\(?:image\\|verb\\){"
          "\\|.*[^@]\\(?:@@\\)*@c\\(?:omment\\)?\\(?:[ \t]\\|$\\)")
  "Pattern of a line whose line breaks or spaces matter.
Such a line begins with an @-command without braces or \\input, or holds
@image, @verb, or a comment after text.")

(defconst format-texinfo-definition
  (concat "[ \t]*@"
          (regexp-opt '("alias" "definfoenclose" "linemacro" "macro" "rmacro"))
          "[ \t]+\\([[:alnum:]_-]+\\)")
  "Pattern of a line that defines a new command.
The first group is the name of the macro, alias, or highlighting command.")

(defconst format-texinfo-continued
  (concat ".*" format-texinfo-odd-at "$")
  "Pattern of a line that ends with an @, which continues it.")

(defconst format-texinfo-broken
  (concat ".*" format-texinfo-odd-at "\\*?$")
  "Pattern of a line that ends with @* or an @, after which a paragraph ends.")

(defconst format-texinfo-mid-break
  (concat format-texinfo-odd-at "\\*\\([ \t]+\\)[^ \t]")
  "Pattern of @* in the middle of a line, with the spaces after it.")

(defun format-texinfo--nobreak-p ()
  "Return non-nil if the fill must not break the line at point.
The fill calls this with point before or after the spaces between two
words.  It must not break the line before a word that would read as an
@-command without braces, or after @ followed by a space, which is a
command itself.  Nor must it break the line after a word that ends like a
sentence but is followed by one space, such as @samp{cresc.}, which the
next fill would read as the end of a sentence at the end of a line."
  (or (save-excursion
        (skip-chars-forward " \t")
        (looking-at format-texinfo-command))
      (save-excursion
        (skip-chars-backward " \t")
        (or (looking-back format-texinfo-odd-at (line-beginning-position))
            (and (looking-back sentence-end-base (line-beginning-position))
                 (looking-at "[ \t][^ \t\n]"))))))

(defun format-texinfo--open-braces (open)
  "Return OPEN plus the braces that the line at point opens and closes."
  (save-excursion
    (let ((end (line-end-position)))
      (while (re-search-forward "@.\\|[{}]" end t)
        (pcase (match-string 0)
          ("{" (setq open (1+ open)))
          ("}" (setq open (max 0 (1- open))))))
      open)))

(defun format-texinfo--continues-p (open)
  "Return non-nil if the line after point continues the line at point.
OPEN is the number of braces open at the end of the line at point."
  (or (> open 0) (looking-at format-texinfo-continued)))

(defun format-texinfo--fill (start end indent)
  "Fill the lines from START to the line at END with INDENT before each."
  (let ((fill-prefix indent))
    (fill-region-as-paragraph start end))
  (goto-char end))

(defun format-texinfo-buffer ()
  "Fill the paragraphs of the Texinfo buffer and fix its whitespace."
  (delete-trailing-whitespace)
  (goto-char (point-min))
  (let ((env nil) (depth 0) (open 0) (more nil) (macros nil) (calls nil)
        (start nil) (indent nil) (bye nil))
    (cl-flet ((flush ()
                (when start
                  (format-texinfo--fill start (point-marker) indent)
                  (setq start nil))))
      (while (not (or bye (eobp)))
        (cond
         ;; Blank line, which ends a paragraph
         ((looking-at "^$")
          (flush)
          (setq open 0 more nil)
          (forward-line 1))
         ;; Line of an environment whose line breaks are kept
         (env
          (when (looking-at (concat "[ \t]*@\\(end[ \t]+\\)?" env
                                    "\\(?:[ \t]\\|$\\)"))
            (setq depth (if (match-beginning 1) (1- depth) (1+ depth))))
          (when (= depth 0)
            (setq env nil))
          (forward-line 1))
         ;; Line that continues a kept line
         (more
          (setq open (format-texinfo--open-braces open)
                more (format-texinfo--continues-p open))
          (forward-line 1))
         ;; Line whose line breaks or spaces matter
         ((or (looking-at format-texinfo-fixed)
              (and calls (looking-at calls)))
          (flush)
          (setq open (format-texinfo--open-braces open)
                more (format-texinfo--continues-p open))
          (when (looking-at "[ \t]*@\\([[:alpha:]]+\\)")
            (let ((command (match-string 1)))
              (cond ((string-match-p format-texinfo-kept command)
                     (setq env command depth 1))
                    ((equal command "bye")
                     (setq bye t)))))
          (when (looking-at format-texinfo-definition)
            (push (match-string 1) macros)
            (setq calls (concat ".*@" (regexp-opt macros)
                                "\\(?:[^[:alnum:]_-]\\|$\\)")))
          (forward-line 1))
         ;; Prose, which continues the paragraph unless its indentation
         ;; changes
         (t
          (let ((here (and (looking-at "[ \t]*") (match-string 0))))
            (unless (equal here indent)
              (flush))
            (unless start
              (setq start (point-marker) indent here))
            ;; Line that @* breaks in the middle, split in two
            (save-excursion
              (when (re-search-forward format-texinfo-mid-break
                                       (line-end-position) t)
                (replace-match (concat "\n" indent) t t nil 1)))
            (let ((broken (looking-at format-texinfo-broken)))
              (forward-line 1)
              (when broken
                (flush))))))))
    (when start
      (format-texinfo--fill start (point-max-marker) indent)))
  (delete-trailing-whitespace))

(dolist (file command-line-args-left)
  (with-current-buffer (find-file-noselect file)
    (texinfo-mode)
    (set-buffer-file-coding-system 'utf-8-unix)
    (setq case-fold-search nil
          fill-column 72
          sentence-end-double-space t
          adaptive-fill-mode nil
          indent-tabs-mode nil
          require-final-newline t)
    (add-hook 'fill-nobreak-predicate #'format-texinfo--nobreak-p nil t)
    (format-texinfo-buffer)
    (save-buffer)))

(setq command-line-args-left nil)

;;; format-texinfo.el ends here
