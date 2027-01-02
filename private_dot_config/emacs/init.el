;;; -*- lexical-binding: t; -*-

;;; Separate Customize output from init.el
(setopt custom-file (locate-user-emacs-file "custom.el"))
(when (file-exists-p custom-file)
  (load custom-file))

;;; Package Archives
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;;; Add custom module directory to load-path
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

(require 'init-shell)
(require 'init-ui)
(require 'init-editing)
(require 'init-dired)
(require 'init-lsp)
(require 'init-completion)
(require 'init-git)
(require 'init-org)
(require 'init-keybind)
(require 'init-kitty)
(require 'init-modeline)
(require 'init-ghostel)
