;; -*- lexical-binding: t; -*-
;; ----- QoL settings -----
(setq make-backup-files nil)

(setq disabled-command-function nil)

(menu-bar-mode -1)
(tool-bar-mode -1)

(set-frame-font "GeistMono NF 14")

(blink-cursor-mode -1)

(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

(electric-pair-mode 1)

(setq inhibit-startup-screen t)

;; ----- Custom variables -----
(custom-set-variables
 '(package-selected-packages '(evil)))

(provide 'my-settings)
