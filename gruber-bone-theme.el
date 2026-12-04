;;; gruber-bone-theme.el --- Gruber Bone: a light inverse of Gruber Darker -*- lexical-binding: t -*-

;; Copyright (C) 2013-2016 Alexey Kutepov a.k.a rexim
;; Copyright (C) 2009-2010 Jason R. Blevins

;; Based on gruber-darker-theme by Alexey Kutepov <reximkut@gmail.com>
;; Original URL: http://github.com/rexim/gruber-darker-theme
;; Version: 0.1
;; Package-Requires: ((emacs "24.1"))
;; Permission is hereby granted, free of charge, to any person
;; obtaining a copy of this software and associated documentation
;; files (the "Software"), to deal in the Software without
;; restriction, including without limitation the rights to use, copy,
;; modify, merge, publish, distribute, sublicense, and/or sell copies
;; of the Software, and to permit persons to whom the Software is
;; furnished to do so, subject to the following conditions:

;; The above copyright notice and this permission notice shall be
;; included in all copies or substantial portions of the Software.

;; THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
;; EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
;; MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
;; NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS
;; BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN
;; ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
;; CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
;; SOFTWARE.

;;; Commentary:
;;
;; Gruber Bone is the opposite of Gruber Darker.  Every colour of the
;; original palette was RGB-inverted (255 - each channel), so yellow
;; keywords become ultramarine, green strings violet, brown comments
;; cobalt, quartz a plum grey and niagara an umber.  The inverted grey
;; background was warmed to bone white (#f4efe2).
;;
;; Each colour was then darkened, keeping its hue, until it meets
;; WCAG 2.2 level AA: 4.5:1 for text against every background it is
;; drawn on (default background, region and mode line), and 3:1 for
;; non-text marks such as the fringe and the window divider.
;;
;; Palette names follow the new hues.  Mapping to gruber-darker:
;;   white -> black       black -> white       red -> teal
;;   green -> violet      yellow -> ultramarine
;;   brown -> cobalt      quartz -> plum       niagara -> umber
;;   wisteria -> olive
;; Two colours are new because one darker colour could not serve both
;; as text and as a background: `muted' (line numbers, shadow) and
;; `border' (fringe, vertical border).
;;
;; Fixes relative to gruber-darker-theme.el 0.7: `nil' colours are now
;; `unspecified' (Emacs 29 warns about nil), the `:forground' typos in
;; flymake are corrected, `completions-annotations' inherits `shadow'
;; instead of the quoted symbol, `linum' is no longer double-quoted, the
;; `frame-background-mode' variable name is spelled correctly, and
;; `show-paren-match', `show-paren-mismatch' and `lazy-highlight' are
;; themed next to their obsolete names.
;;
;; Installation: put this file in a directory on `custom-theme-load-path'
;; and run M-x load-theme RET gruber-bone RET.

;;; Code:

(deftheme gruber-bone
  "Gruber Bone: a light, WCAG AA inverse of Gruber Darker.")

;; Please, install rainbow-mode.
;; Colors with +x are further from the background, -x are closer,
;; except for bg-1, which is the lightest background.
(let ((gruber-bone-fg          "#1b1b10")
      (gruber-bone-fg+1        "#0b0b00")
      (gruber-bone-fg+2        "#0a0a0a")
      (gruber-bone-black       "#000000")
      (gruber-bone-white       "#ffffff")
      (gruber-bone-bg-1        "#faf7f0")
      (gruber-bone-bg          "#f4efe2")
      (gruber-bone-bg+1        "#e3dccb")
      (gruber-bone-bg+2        "#dfd8c4")
      (gruber-bone-bg+3        "#dcd4bf")
      (gruber-bone-bg+4        "#cbc2aa")
      (gruber-bone-border      "#707f78")
      (gruber-bone-muted       "#656e66")
      (gruber-bone-teal-1      "#006b66")
      (gruber-bone-teal        "#006662")
      (gruber-bone-teal+1      "#005a56")
      (gruber-bone-violet      "#8232bb")
      (gruber-bone-ultramarine "#0022cc")
      (gruber-bone-cobalt      "#295c9d")
      (gruber-bone-plum        "#6a5660")
      (gruber-bone-umber-2     "#d9d3c3")
      (gruber-bone-umber-1     "#b0a68f")
      (gruber-bone-umber       "#695937")
      (gruber-bone-olive       "#575f30")
      )
  (custom-theme-set-variables
   'gruber-bone
   '(frame-background-mode (quote light)))

  (custom-theme-set-faces
   'gruber-bone

   ;; Agda2
   `(agda2-highlight-datatype-face ((t (:foreground ,gruber-bone-plum))))
   `(agda2-highlight-primitive-type-face ((t (:foreground ,gruber-bone-plum))))
   `(agda2-highlight-function-face ((t (:foreground ,gruber-bone-umber))))
   `(agda2-highlight-keyword-face ((t ,(list :foreground gruber-bone-ultramarine
                                             :bold t))))
   `(agda2-highlight-inductive-constructor-face ((t (:foreground ,gruber-bone-violet))))
   `(agda2-highlight-number-face ((t (:foreground ,gruber-bone-olive))))

   ;; AUCTeX
   `(font-latex-bold-face ((t (:foreground ,gruber-bone-plum :bold t))))
   `(font-latex-italic-face ((t (:foreground ,gruber-bone-plum :italic t))))
   `(font-latex-math-face ((t (:foreground ,gruber-bone-violet))))
   `(font-latex-sectioning-5-face ((t ,(list :foreground gruber-bone-umber
                                             :bold t))))
   `(font-latex-slide-title-face ((t (:foreground ,gruber-bone-umber))))
   `(font-latex-string-face ((t (:foreground ,gruber-bone-violet))))
   `(font-latex-warning-face ((t (:foreground ,gruber-bone-teal))))

   ;; Basic Coloring (or Uncategorized)
   `(border ((t ,(list :background gruber-bone-bg-1
                       :foreground gruber-bone-border))))
   `(cursor ((t (:background ,gruber-bone-ultramarine))))
   `(default ((t ,(list :foreground gruber-bone-fg
                        :background gruber-bone-bg))))
   `(fringe ((t ,(list :background 'unspecified
                       :foreground gruber-bone-border))))
   `(vertical-border ((t ,(list :foreground gruber-bone-border))))
   `(link ((t (:foreground ,gruber-bone-umber :underline t))))
   `(link-visited ((t (:foreground ,gruber-bone-olive :underline t))))
   `(match ((t (:background ,gruber-bone-bg+4))))
   `(shadow ((t (:foreground ,gruber-bone-muted))))
   `(minibuffer-prompt ((t (:foreground ,gruber-bone-umber))))
   `(region ((t (:background ,gruber-bone-bg+3 :foreground unspecified))))
   `(secondary-selection ((t ,(list :background gruber-bone-bg+3
                                    :foreground 'unspecified))))
   `(trailing-whitespace ((t ,(list :foreground gruber-bone-white
                                    :background gruber-bone-teal))))
   `(tooltip ((t ,(list :background gruber-bone-bg+4
                        :foreground gruber-bone-black))))

   ;; Calendar
   `(holiday-face ((t (:foreground ,gruber-bone-teal))))

   ;; Compilation
   `(compilation-info ((t ,(list :foreground gruber-bone-violet
                                 :inherit 'unspecified))))
   `(compilation-warning ((t ,(list :foreground gruber-bone-cobalt
                                    :bold t
                                    :inherit 'unspecified))))
   `(compilation-error ((t (:foreground ,gruber-bone-teal+1))))
   `(compilation-mode-line-fail ((t ,(list :foreground gruber-bone-teal
                                           :weight 'bold
                                           :inherit 'unspecified))))
   `(compilation-mode-line-exit ((t ,(list :foreground gruber-bone-violet
                                           :weight 'bold
                                           :inherit 'unspecified))))

   ;; Completion
   `(completions-annotations ((t (:inherit shadow))))

   ;; Custom
   `(custom-state ((t (:foreground ,gruber-bone-violet))))

   ;; Diff
   `(diff-removed ((t ,(list :foreground gruber-bone-teal+1
                             :background 'unspecified))))
   `(diff-added ((t ,(list :foreground gruber-bone-violet
                           :background 'unspecified))))

   ;; Dired
   `(dired-directory ((t (:foreground ,gruber-bone-umber :weight bold))))
   `(dired-ignored ((t ,(list :foreground gruber-bone-plum
                              :inherit 'unspecified))))

   ;; Ebrowse
   `(ebrowse-root-class ((t (:foreground ,gruber-bone-umber :weight bold))))
   `(ebrowse-progress ((t (:background ,gruber-bone-umber))))

   ;; Egg
   `(egg-branch ((t (:foreground ,gruber-bone-ultramarine))))
   `(egg-branch-mono ((t (:foreground ,gruber-bone-ultramarine))))
   `(egg-diff-add ((t (:foreground ,gruber-bone-violet))))
   `(egg-diff-del ((t (:foreground ,gruber-bone-teal))))
   `(egg-diff-file-header ((t (:foreground ,gruber-bone-olive))))
   `(egg-help-header-1 ((t (:foreground ,gruber-bone-ultramarine))))
   `(egg-help-header-2 ((t (:foreground ,gruber-bone-umber))))
   `(egg-log-HEAD-name ((t (:box (:color ,gruber-bone-fg)))))
   `(egg-reflog-mono ((t (:foreground ,gruber-bone-muted))))
   `(egg-section-title ((t (:foreground ,gruber-bone-ultramarine))))
   `(egg-text-base ((t (:foreground ,gruber-bone-fg))))
   `(egg-term ((t (:foreground ,gruber-bone-ultramarine))))

   ;; ERC
   `(erc-notice-face ((t (:foreground ,gruber-bone-olive))))
   `(erc-timestamp-face ((t (:foreground ,gruber-bone-violet))))
   `(erc-input-face ((t (:foreground ,gruber-bone-teal+1))))
   `(erc-my-nick-face ((t (:foreground ,gruber-bone-teal+1))))

   ;; EShell
   `(eshell-ls-backup ((t (:foreground ,gruber-bone-plum))))
   `(eshell-ls-directory ((t (:foreground ,gruber-bone-umber))))
   `(eshell-ls-executable ((t (:foreground ,gruber-bone-violet))))
   `(eshell-ls-symlink ((t (:foreground ,gruber-bone-ultramarine))))

   ;; Font Lock
   `(font-lock-builtin-face ((t (:foreground ,gruber-bone-ultramarine))))
   `(font-lock-comment-face ((t (:foreground ,gruber-bone-cobalt))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,gruber-bone-cobalt))))
   `(font-lock-constant-face ((t (:foreground ,gruber-bone-plum))))
   `(font-lock-doc-face ((t (:foreground ,gruber-bone-violet))))
   `(font-lock-doc-string-face ((t (:foreground ,gruber-bone-violet))))
   `(font-lock-function-name-face ((t (:foreground ,gruber-bone-umber))))
   `(font-lock-keyword-face ((t (:foreground ,gruber-bone-ultramarine :bold t))))
   `(font-lock-preprocessor-face ((t (:foreground ,gruber-bone-plum))))
   `(font-lock-reference-face ((t (:foreground ,gruber-bone-plum))))
   `(font-lock-string-face ((t (:foreground ,gruber-bone-violet))))
   `(font-lock-type-face ((t (:foreground ,gruber-bone-plum))))
   `(font-lock-variable-name-face ((t (:foreground ,gruber-bone-fg+1))))
   `(font-lock-warning-face ((t (:foreground ,gruber-bone-teal))))

   ;; Flymake
   `(flymake-errline
     ((((supports :underline (:style wave)))
       (:underline (:style wave :color ,gruber-bone-teal)
                   :foreground unspecified
                   :background unspecified
                   :inherit unspecified))
      (t (:foreground ,gruber-bone-teal :weight bold :underline t))))
   `(flymake-warnline
     ((((supports :underline (:style wave)))
       (:underline (:style wave :color ,gruber-bone-ultramarine)
                   :foreground unspecified
                   :background unspecified
                   :inherit unspecified))
      (t (:foreground ,gruber-bone-ultramarine :weight bold :underline t))))
   `(flymake-infoline
     ((((supports :underline (:style wave)))
       (:underline (:style wave :color ,gruber-bone-violet)
                   :foreground unspecified
                   :background unspecified
                   :inherit unspecified))
      (t (:foreground ,gruber-bone-violet :weight bold :underline t))))

   ;; Flyspell
   `(flyspell-incorrect
     ((((supports :underline (:style wave)))
       (:underline (:style wave :color ,gruber-bone-teal) :inherit unspecified))
      (t (:foreground ,gruber-bone-teal :weight bold :underline t))))
   `(flyspell-duplicate
     ((((supports :underline (:style wave)))
       (:underline (:style wave :color ,gruber-bone-ultramarine) :inherit unspecified))
      (t (:foreground ,gruber-bone-ultramarine :weight bold :underline t))))

   ;; Helm
   `(helm-candidate-number ((t ,(list :background gruber-bone-bg+2
                                      :foreground gruber-bone-ultramarine
                                      :bold t))))
   `(helm-ff-directory ((t ,(list :foreground gruber-bone-umber
                                  :background gruber-bone-bg
                                  :bold t))))
   `(helm-ff-executable ((t (:foreground ,gruber-bone-violet))))
   `(helm-ff-file ((t (:foreground ,gruber-bone-fg :inherit unspecified))))
   `(helm-ff-invalid-symlink ((t ,(list :foreground gruber-bone-bg
                                        :background gruber-bone-teal))))
   `(helm-ff-symlink ((t (:foreground ,gruber-bone-ultramarine :bold t))))
   `(helm-selection-line ((t (:background ,gruber-bone-bg+1))))
   `(helm-selection ((t (:background ,gruber-bone-bg+1 :underline nil))))
   `(helm-source-header ((t ,(list :foreground gruber-bone-ultramarine
                                   :background gruber-bone-bg
                                   :box (list :line-width -1
                                              :style 'released-button)))))

   ;; Ido
   `(ido-first-match ((t (:foreground ,gruber-bone-ultramarine :bold nil))))
   `(ido-only-match ((t (:foreground ,gruber-bone-cobalt :weight bold))))
   `(ido-subdir ((t (:foreground ,gruber-bone-umber :weight bold))))

   ;; Info
   `(info-xref ((t (:foreground ,gruber-bone-umber))))
   `(info-visited ((t (:foreground ,gruber-bone-olive))))

   ;; Jabber
   `(jabber-chat-prompt-foreign ((t ,(list :foreground gruber-bone-plum
                                           :bold nil))))
   `(jabber-chat-prompt-local ((t (:foreground ,gruber-bone-ultramarine))))
   `(jabber-chat-prompt-system ((t (:foreground ,gruber-bone-violet))))
   `(jabber-rare-time-face ((t (:foreground ,gruber-bone-violet))))
   `(jabber-roster-user-online ((t (:foreground ,gruber-bone-violet))))
   `(jabber-activity-face ((t (:foreground ,gruber-bone-teal))))
   `(jabber-activity-personal-face ((t (:foreground ,gruber-bone-ultramarine :bold t))))

   ;; Line Highlighting
   `(highlight ((t (:background ,gruber-bone-bg+1 :foreground unspecified))))
   `(highlight-current-line-face ((t ,(list :background gruber-bone-bg+1
                                            :foreground 'unspecified))))

   ;; line numbers
   `(line-number ((t (:inherit default :foreground ,gruber-bone-muted))))
   `(line-number-current-line ((t (:inherit line-number :foreground ,gruber-bone-ultramarine))))

   ;; Linum
   `(linum ((t ,(list :foreground gruber-bone-muted
                      :background gruber-bone-bg))))

   ;; Magit
   `(magit-branch ((t (:foreground ,gruber-bone-umber))))
   `(magit-diff-hunk-header ((t (:background ,gruber-bone-bg+2))))
   `(magit-diff-file-header ((t (:background ,gruber-bone-bg+4))))
   `(magit-log-sha1 ((t (:foreground ,gruber-bone-teal+1))))
   `(magit-log-author ((t (:foreground ,gruber-bone-cobalt))))
   `(magit-log-head-label-remote ((t ,(list :foreground gruber-bone-violet
                                            :background gruber-bone-bg+1))))
   `(magit-log-head-label-local ((t ,(list :foreground gruber-bone-umber
                                           :background gruber-bone-bg+1))))
   `(magit-log-head-label-tags ((t ,(list :foreground gruber-bone-ultramarine
                                          :background gruber-bone-bg+1))))
   `(magit-log-head-label-head ((t ,(list :foreground gruber-bone-fg
                                          :background gruber-bone-bg+1))))
   `(magit-item-highlight ((t (:background ,gruber-bone-bg+1))))
   `(magit-tag ((t ,(list :foreground gruber-bone-ultramarine
                          :background gruber-bone-bg))))
   `(magit-blame-heading ((t ,(list :background gruber-bone-bg+1
                                    :foreground gruber-bone-fg))))

   ;; Message
   `(message-header-name ((t (:foreground ,gruber-bone-violet))))

   ;; Mode Line
   `(mode-line ((t ,(list :background gruber-bone-bg+1
                          :foreground gruber-bone-black))))
   `(mode-line-buffer-id ((t ,(list :background gruber-bone-bg+1
                                    :foreground gruber-bone-black))))
   `(mode-line-inactive ((t ,(list :background gruber-bone-bg+1
                                   :foreground gruber-bone-plum))))

   ;; Neo Dir
   `(neo-dir-link-face ((t (:foreground ,gruber-bone-umber))))

   ;; Org Mode
   `(org-agenda-structure ((t (:foreground ,gruber-bone-umber))))
   `(org-column ((t (:background ,gruber-bone-bg-1))))
   `(org-column-title ((t (:background ,gruber-bone-bg-1 :underline t :weight bold))))
   `(org-done ((t (:foreground ,gruber-bone-violet))))
   `(org-todo ((t (:foreground ,gruber-bone-teal-1))))
   `(org-upcoming-deadline ((t (:foreground ,gruber-bone-ultramarine))))

   ;; Search
   `(isearch ((t ,(list :foreground gruber-bone-white
                        :background gruber-bone-fg+2))))
   `(isearch-fail ((t ,(list :foreground gruber-bone-white
                             :background gruber-bone-teal))))
   `(isearch-lazy-highlight-face ((t ,(list
                                       :foreground gruber-bone-fg+1
                                       :background gruber-bone-umber-1))))
   `(lazy-highlight ((t ,(list :foreground gruber-bone-fg+1
                               :background gruber-bone-umber-1))))

   ;; Sh
   `(sh-quoted-exec ((t (:foreground ,gruber-bone-teal+1))))

   ;; Show Paren
   `(show-paren-match-face ((t (:background ,gruber-bone-bg+4))))
   `(show-paren-mismatch-face ((t (:background ,gruber-bone-teal-1))))
   `(show-paren-match ((t (:background ,gruber-bone-bg+4))))
   `(show-paren-mismatch ((t ,(list :background gruber-bone-teal-1
                                    :foreground gruber-bone-white))))

   ;; Slime
   `(slime-repl-inputed-output-face ((t (:foreground ,gruber-bone-teal))))

   ;; Tuareg
   `(tuareg-font-lock-governing-face ((t (:foreground ,gruber-bone-ultramarine))))

   ;; Speedbar
   `(speedbar-directory-face ((t ,(list :foreground gruber-bone-umber
                                        :weight 'bold))))
   `(speedbar-file-face ((t (:foreground ,gruber-bone-fg))))
   `(speedbar-highlight-face ((t (:background ,gruber-bone-bg+1))))
   `(speedbar-selected-face ((t (:foreground ,gruber-bone-teal))))
   `(speedbar-tag-face ((t (:foreground ,gruber-bone-ultramarine))))

   ;; Which Function
   `(which-func ((t (:foreground ,gruber-bone-olive))))

   ;; Whitespace
   `(whitespace-space ((t ,(list :background gruber-bone-bg
                                 :foreground gruber-bone-bg+1))))
   `(whitespace-tab ((t ,(list :background gruber-bone-bg
                               :foreground gruber-bone-bg+1))))
   `(whitespace-hspace ((t ,(list :background gruber-bone-bg
                                  :foreground gruber-bone-bg+2))))
   `(whitespace-line ((t ,(list :background gruber-bone-bg+2
                                :foreground gruber-bone-teal+1))))
   `(whitespace-newline ((t ,(list :background gruber-bone-bg
                                   :foreground gruber-bone-bg+2))))
   `(whitespace-trailing ((t ,(list :background gruber-bone-teal
                                    :foreground gruber-bone-teal))))
   `(whitespace-empty ((t ,(list :background gruber-bone-ultramarine
                                 :foreground gruber-bone-ultramarine))))
   `(whitespace-indentation ((t ,(list :background gruber-bone-ultramarine
                                       :foreground gruber-bone-white))))
   `(whitespace-space-after-tab ((t ,(list :background gruber-bone-ultramarine
                                           :foreground gruber-bone-ultramarine))))
   `(whitespace-space-before-tab ((t ,(list :background gruber-bone-cobalt
                                            :foreground gruber-bone-cobalt))))

   ;; tab-bar
   `(tab-bar ((t (:background ,gruber-bone-bg+1 :foreground ,gruber-bone-plum))))
   `(tab-bar-tab ((t (:background unspecified :foreground ,gruber-bone-ultramarine :weight bold))))
   `(tab-bar-tab-inactive ((t (:background unspecified))))

   ;; vterm / ansi-term
   `(term-color-black ((t (:foreground ,gruber-bone-bg+3 :background ,gruber-bone-bg+4))))
   `(term-color-red ((t (:foreground ,gruber-bone-teal-1 :background ,gruber-bone-teal-1))))
   `(term-color-green ((t (:foreground ,gruber-bone-violet :background ,gruber-bone-violet))))
   `(term-color-blue ((t (:foreground ,gruber-bone-umber :background ,gruber-bone-umber))))
   `(term-color-yellow ((t (:foreground ,gruber-bone-ultramarine :background ,gruber-bone-ultramarine))))
   `(term-color-magenta ((t (:foreground ,gruber-bone-olive :background ,gruber-bone-olive))))
   `(term-color-cyan ((t (:foreground ,gruber-bone-plum :background ,gruber-bone-plum))))
   `(term-color-white ((t (:foreground ,gruber-bone-fg :background ,gruber-bone-black))))

   ;; company-mode
   `(company-tooltip ((t (:foreground ,gruber-bone-fg :background ,gruber-bone-bg+1))))
   `(company-tooltip-annotation ((t (:foreground ,gruber-bone-cobalt :background ,gruber-bone-bg+1))))
   `(company-tooltip-annotation-selection ((t (:foreground ,gruber-bone-cobalt :background ,gruber-bone-bg-1))))
   `(company-tooltip-selection ((t (:foreground ,gruber-bone-fg :background ,gruber-bone-bg-1))))
   `(company-tooltip-mouse ((t (:background ,gruber-bone-bg-1))))
   `(company-tooltip-common ((t (:foreground ,gruber-bone-violet))))
   `(company-tooltip-common-selection ((t (:foreground ,gruber-bone-violet))))
   `(company-scrollbar-fg ((t (:background ,gruber-bone-bg-1))))
   `(company-scrollbar-bg ((t (:background ,gruber-bone-bg+2))))
   `(company-preview ((t (:background ,gruber-bone-violet))))
   `(company-preview-common ((t (:foreground ,gruber-bone-violet :background ,gruber-bone-bg-1))))

   ;; Proof General
   `(proof-locked-face ((t (:background ,gruber-bone-umber-2))))

   ;; Orderless
   `(orderless-match-face-0 ((t (:foreground ,gruber-bone-ultramarine))))
   `(orderless-match-face-1 ((t (:foreground ,gruber-bone-violet))))
   `(orderless-match-face-2 ((t (:foreground ,gruber-bone-cobalt))))
   `(orderless-match-face-3 ((t (:foreground ,gruber-bone-plum))))
   ))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'gruber-bone)

;; Local Variables:
;; no-byte-compile: t
;; indent-tabs-mode: nil
;; eval: (when (fboundp 'rainbow-mode) (rainbow-mode +1))
;; End:

;;; gruber-bone-theme.el ends here
