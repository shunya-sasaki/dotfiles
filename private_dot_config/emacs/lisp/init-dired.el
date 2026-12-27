;;; -*- lexical-binding: t; -*-

;;; Dired (Built-in Filer)
(use-package dired
  :ensure nil
  :custom
  (dired-dwim-target t)                        ; Guess copy/move target from another Dired window
  (dired-kill-when-opening-new-dired-buffer t) ; Reuse buffer when navigating directories
  (dired-auto-revert-buffer t)                 ; Auto-refresh when revisiting Dired
  (dired-listing-switches "-alh")              ; Human-readable file sizes
  :hook
  ;; Start with a clean view (hide permissions/owners; toggle with "(")
  (dired-mode . dired-hide-details-mode)
  :bind
  ("C-x C-j" . dired-jump))                    ; Open Dired at the current file's directory
;;; Dired Icons (Nerd Fonts)
(use-package nerd-icons-dired
  :ensure t
  :hook (dired-mode . nerd-icons-dired-mode))

(provide 'init-dired)
