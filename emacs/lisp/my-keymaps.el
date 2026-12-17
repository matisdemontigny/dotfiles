;; -*- lexical-binding: t; -*-

;; ----- Emacs -----
(defun my-dired-emacs-config ()
  "Opens the user emacs directory"
  (interactive)
  (dired user-emacs-directory))
(global-set-key (kbd "C-c e") #'my-dired-emacs-config)

;; ----- Evil -----
(evil-set-leader 'normal (kbd "SPC"))
(evil-global-set-key 'normal (kbd "<leader>e") #'my-dired-emacs-config)
(evil-global-set-key 'normal (kbd "<leader>d") #'dired-jump)
(evil-global-set-key 'normal (kbd "<leader>g") #'magit-status)

;; ----- Provide -----
(provide 'my-keymaps)
