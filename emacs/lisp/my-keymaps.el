;;; my-keymaps.el --- My keymaps -*- lexical-binding: t; -*-

;;; Code:
;; ----- Emacs -----
(defun my-dired-emacs-config ()
  "Opens the user's Emacs configuration directory."
  (interactive)
  (dired user-emacs-directory))
(global-set-key (kbd "C-c e") #'my-dired-emacs-config)

;; ----- Evil -----
(evil-set-leader 'normal (kbd "SPC"))
(evil-global-set-key 'normal (kbd "<leader>e") #'my-dired-emacs-config)
(evil-global-set-key 'normal (kbd "<leader>s") #'save-buffer)
(evil-global-set-key 'normal (kbd "<leader>d") #'dired-jump)
(evil-global-set-key 'normal (kbd "<leader>g") #'magit-status)

;; ----- Provide -----
(provide 'my-keymaps)
;;; my-keymaps.el ends here
