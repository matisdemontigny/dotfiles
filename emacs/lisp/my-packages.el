;; -*- lexical-binding: t; -*-
;; ----- Package manager -----
(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))
(package-initialize)
(package-refresh-contents)

;; ----- Packages -----
(unless (package-installed-p 'magit)
  (package-install 'magit))

(unless (package-installed-p 'evil)
  (package-install 'evil))
(require 'evil)
(evil-mode 1)

;; ----- Provide -----
(provide 'my-packages)
