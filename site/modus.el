;;; modus.el --- Colors of the website from the Modus themes  -*- lexical-binding: t -*-

;; Writer of the colors of the website, which Emacs runs in batch mode, as
;; site/site.mk does:
;;
;;   emacs --batch --quick --load=site/modus.el
;;
;; It prints a stylesheet that gives the root element a custom property
;; for each color in modus-colors, named after the color, as --fg-link
;; for fg-link.  Its value is the color in modus-operandi in the light
;; color scheme and in modus-vivendi in the dark one, the Modus themes
;; that Emacs bundles.

(require-theme 'modus-themes)

(defconst modus-colors '(bg-main fg-main fg-link fg-link-visited border)
  "Colors of the Modus themes that site/static/css/mutopia.css uses.")

;; Palettes of the two themes, which loading them defines
(dolist (theme '(modus-operandi modus-vivendi))
  (load-theme theme t t))

(defun modus-value (color theme)
  "Value of COLOR in THEME, which must be a color in hexadecimal RGB."
  (let ((value (modus-themes-get-color-value color nil theme)))
    (unless (and (stringp value)
                 (string-match-p "\\`#[[:xdigit:]]\\{6\\}\\'" value))
      (error "%s is no color in %s: %S" color theme value))
    value))

(princ
 (concat
  (format "/* Colors of the Modus themes of Emacs %s: modus-operandi in the
   light color scheme and modus-vivendi in the dark one.  site/modus.el
   writes this file. */\n" emacs-version)
  ":root {\n"
  (mapconcat (lambda (color)
               (format "  --%s: light-dark(%s, %s);\n" color
                       (modus-value color 'modus-operandi)
                       (modus-value color 'modus-vivendi)))
             modus-colors)
  "}\n"))

;;; modus.el ends here
