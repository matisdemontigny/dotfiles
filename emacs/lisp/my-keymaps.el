;; -*- lexical-binding: t; -*-

(defun my-dired-emacs-config ()
  (interactive)
  (dired user-emacs-directory))
(global-set-key (kbd "C-c e") #'my-dired-emacs-config)

(provide 'my-keymaps)
