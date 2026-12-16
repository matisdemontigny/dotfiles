;;; vesper-theme.el --- Dark theme with peppermint and orange accents -*- lexical-binding: t; -*-

;; Author: Your Name <you@example.com>
;; Version: 0.1.0
;; Package-Requires: ((emacs "27.1"))
;; Keywords: faces
;; URL: https://github.com/you/vesper-theme
;; SPDX-License-Identifier: GPL-3.0-or-later

;;; Commentary:

;; An Emacs port of the Vesper theme by Rauno Freiberg
;; (https://github.com/raunofreiberg/vesper).  The colors follow the
;; VS Code version collected in https://github.com/vladzima/vesper-theme.

;;; Code:

(deftheme vesper "Dark theme with peppermint and orange accents.")

(let ((class '((class color) (min-colors 89)))
      (bg       "#101010")
      (bg-alt   "#161616")
      (bg-ui    "#232323")
      (bg-hover "#282828")
      (region   "#333333")
      (dim      "#505050")
      (comment  "#575757")
      (gray     "#a0a0a0")
      (fg       "#ffffff")
      (orange   "#ffc799")
      (mint     "#99ffe4")
      (red      "#ff8080"))
  (custom-theme-set-faces
   'vesper

   ;; Basics
   `(default ((,class (:background ,bg :foreground ,fg))))
   `(cursor ((,class (:background ,orange))))
   `(region ((,class (:background ,region :extend t))))
   `(highlight ((,class (:background ,bg-hover))))
   `(hl-line ((,class (:background ,bg-alt :extend t))))
   `(fringe ((,class (:background ,bg))))
   `(vertical-border ((,class (:foreground ,bg-hover))))
   `(shadow ((,class (:foreground ,gray))))
   `(link ((,class (:foreground ,orange :underline t))))
   `(minibuffer-prompt ((,class (:foreground ,orange :weight bold))))
   `(error ((,class (:foreground ,red))))
   `(warning ((,class (:foreground ,orange))))
   `(success ((,class (:foreground ,mint))))

   ;; Line numbers and mode line
   `(line-number ((,class (:background ,bg :foreground ,dim))))
   `(line-number-current-line ((,class (:background ,bg :foreground ,gray))))
   `(mode-line ((,class (:background ,bg-ui :foreground ,gray))))
   `(mode-line-inactive ((,class (:background ,bg-alt :foreground ,dim))))
   `(mode-line-buffer-id ((,class (:foreground ,fg :weight bold))))

   ;; Search and parentheses
   `(isearch ((,class (:background ,orange :foreground ,bg))))
   `(lazy-highlight ((,class (:background ,region :foreground ,orange))))
   `(match ((,class (:foreground ,orange :weight bold))))
   `(show-paren-match ((,class (:background ,region :weight bold))))
   `(show-paren-mismatch ((,class (:background ,red :foreground ,bg))))

   ;; Syntax
   `(font-lock-comment-face ((,class (:foreground ,comment))))
   `(font-lock-comment-delimiter-face ((,class (:foreground ,comment))))
   `(font-lock-doc-face ((,class (:foreground ,comment))))
   `(font-lock-keyword-face ((,class (:foreground ,gray))))
   `(font-lock-builtin-face ((,class (:foreground ,orange))))
   `(font-lock-function-name-face ((,class (:foreground ,orange))))
   `(font-lock-variable-name-face ((,class (:foreground ,fg))))
   `(font-lock-type-face ((,class (:foreground ,orange))))
   `(font-lock-constant-face ((,class (:foreground ,orange))))
   `(font-lock-string-face ((,class (:foreground ,mint))))
   `(font-lock-preprocessor-face ((,class (:foreground ,gray))))
   `(font-lock-warning-face ((,class (:foreground ,red))))

   ;; Completion
   `(completions-common-part ((,class (:foreground ,orange))))

   ;; Diffs
   `(diff-added ((,class (:background "#1a2422" :foreground ,mint :extend t))))
   `(diff-removed ((,class (:background "#241818" :foreground ,red :extend t))))
   `(diff-changed ((,class (:background ,bg-ui :foreground ,orange :extend t))))

   ;; Org
   `(org-level-1 ((,class (:foreground ,orange :weight bold))))
   `(org-level-2 ((,class (:foreground ,mint :weight bold))))
   `(org-level-3 ((,class (:foreground ,fg :weight bold))))
   `(org-code ((,class (:foreground ,gray))))
   `(org-block ((,class (:background ,bg-alt :extend t)))))

  (custom-theme-set-variables
   'vesper))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'vesper)
(provide 'vesper-theme)
;;; vesper-theme.el ends here
