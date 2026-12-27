;;; -*- lexical-binding: t; -*-

;;; Vertical completion UI (replaces fido-vertical-mode)
(use-package vertico
  :ensure t
  :custom
  (vertico-cycle t)
  :init
  (vertico-mode 1))

;;; Space-separated, out-of-order fuzzy matching
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles basic partial-completion)))))

;;; Rich annotations in the minibuffer
(use-package marginalia
  :ensure t
  :init
  (marginalia-mode 1))

;;; Nerd Font icons in minibuffer completion (pairs with marginalia)
(use-package nerd-icons-completion
  :ensure t
  :after marginalia
  :config
  (nerd-icons-completion-mode 1)
  (add-hook 'marginalia-mode-hook #'nerd-icons-completion-marginalia-setup)
  (when marginalia-mode
    (nerd-icons-completion-marginalia-setup)))

;;; Telescope-like search & navigation commands with live preview
(use-package consult
  :ensure t
  :bind (("C-x b"   . consult-buffer)     ; Buffers, recent files, bookmarks
         ("M-y"     . consult-yank-pop)   ; Kill-ring history picker
         ("M-g g"   . consult-goto-line)  ; Jump to line with preview
         ("M-g i"   . consult-imenu)      ; Jump to functions/symbols in buffer
         ("M-s l"   . consult-line)       ; Fuzzy search lines in current buffer
         ("M-s r"   . consult-ripgrep)    ; Live grep via rg (project root)
         ("M-s d"   . consult-fd))        ; Find files via fd (project root)
  :custom
  ;; Narrowing key inside consult-buffer (e.g., "f SPC" for recent files only)
  (consult-narrow-key "<"))

(provide 'init-completion)
