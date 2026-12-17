;; -*- lexical-binding: t; -*-
;; ----- Package manager -----
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

;; ----- Packages -----
(use-package evil
  :init
  (setq evil-want-keybinding nil) ; needed for evil-collection
  :config
  (evil-set-leader 'normal (kbd "SPC"))
  (evil-global-set-key 'normal (kbd "<leader>s") 'save-buffer)
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :config
  (evil-collection-init))

(use-package magit
  :defer t) ; load on first use

(use-package diff-hl
  :config
  (global-diff-hl-mode 1)
  (add-hook 'magit-post-refresh-hook #'diff-hl-magit-post-refresh)) ; refresh diff-hl after magit certain actions

(use-package beacon
  :config
  (beacon-mode 1))

;; ----- Provide -----
(provide 'my-packages)
