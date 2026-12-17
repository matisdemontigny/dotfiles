;; -*- lexical-binding: t; -*-

;; allows to require our feature file in lisp/
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

(add-to-list 'custom-theme-load-path
             (expand-file-name "themes" user-emacs-directory))
(load-theme 'vesper t)
(set-face-attribute 'font-lock-function-name-face nil :slant 'italic)
(set-face-attribute 'font-lock-comment-face nil :slant 'italic)

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file))


(require 'my-settings)
(require 'my-packages)
(require 'my-keymaps)
(require 'my-treesit)
