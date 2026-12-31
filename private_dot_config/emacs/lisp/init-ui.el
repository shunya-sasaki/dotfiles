;;; -*- lexical-binding: t; -*-

;;; UI & Display
(load-theme 'modus-vivendi t)
(set-face-attribute 'region nil
                    :background 'unspecified
                    :foreground 'unspecified
                    :inverse-video t)
(unless (display-graphic-p)
  (set-face-attribute 'default nil :background "unspecified-bg")
  (set-face-attribute 'line-number nil :background "unspecified-bg")
  (set-face-attribute 'line-number-current-line nil :background "unspecified-bg"))

(when (display-graphic-p)
  (tool-bar-mode -1)
  (scroll-bar-mode -1))
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

(fido-vertical-mode 1)
(when (fboundp 'which-key-mode)
  (which-key-mode 1))
(when (fboundp 'global-completion-preview-mode)
  (global-completion-preview-mode 1))
(menu-bar-mode -1)

;;; GUI
(when (display-graphic-p)
  (set-face-attribute 'default nil
                      :family "Moralerspace Neon HW"
                      :height 120)
  (set-fontset-font t 'emoji (font-spec :family "Apple Color Emoji") nil 'prepend)
  (set-fontset-font t 'symbol (font-spec :family "Apple Symbols") nil 'append)
  (add-to-list 'default-frame-alist '(alpha . (80 . 60)))
  (set-frame-parameter nil 'alpha '(80 . 60)))

(provide 'init-ui)
