;;; -*- lexical-binding: t; -*-

;;; Backup & Histories
(setopt make-backup-files nil
        auto-save-default nil
        create-lockfiles nil
        indent-tabs-mode nil
        tab-width 4)

(electric-pair-mode 1)
(global-auto-revert-mode 1)
(savehist-mode 1)
(recentf-mode 1)

;;; Enable OSC52
(setopt xterm-extra-capabilities '(getSelection setSelection modifyOtherKeys))

;;; Tree-sitter
(setopt treesit-font-lock-level 4
        treesit-enabled-modes t
        treesit-auto-install-grammar 'ask)

(provide 'init-editing)
