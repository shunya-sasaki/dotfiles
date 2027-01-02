;;; -*- lexical-binding: t; -*-

(use-package doom-modeline
  :ensure t
  :after nerd-icons
  :init
  (line-number-mode 1)
  (column-number-mode 1)
  (doom-modeline-mode 1)
  :custom
  (doom-modeline-height 24)
  (doom-modeline-bar-width 4)
  (doom-modeline-hud nil)

  (doom-modeline-icon t)
  (doom-modeline-major-mode-icon t)
  (doom-modeline-major-mode-color-icon t)
  (doom-modeline-buffer-state-icon t)
  (doom-modeline-buffer-modification-icon t)

  (doom-modeline-buffer-file-name-style 'file-name)
  (doom-modeline-minor-modes nil)
  (doom-modeline-vcs-max-length 20)

  (doom-modeline-buffer-encoding t)
  (doom-modeline-env-version nil)
  (doom-modeline-lsp t)

  (doom-modeline-modal t)
  (doom-modeline-modal-icon t)

  :config
  (doom-modeline-def-modeline 'main
    '(bar modals matches buffer-info vcs check)
    '(misc-info lsp buffer-encoding major-mode process buffer-position))
  (doom-modeline-set-main-modeline t))

(with-eval-after-load 'doom-modeline
  (set-face-attribute 'mode-line nil :box nil)
  (set-face-attribute 'mode-line-inactive nil :box nil)
  (set-face-attribute 'doom-modeline-bar nil :background "#7aa2f7"))

(provide 'init-modeline)
