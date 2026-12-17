;; -*- lexical-binding: t; -*-

(setopt treesit-enabled-modes t              ; use *-ts-mode where available
        treesit-auto-install-grammar 'ask    ; offer to install missing parsers
        treesit-font-lock-level 4)           ; maximum highlighting

;; Folding, like your foldexpr setup (za, zc, zo in Evil)
(add-hook 'prog-mode-hook #'hs-minor-mode)

(provide 'my-treesit)
