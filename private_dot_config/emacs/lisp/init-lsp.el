;;; -*- lexical-binding: t; -*-

;;; LSP & Diagnostics
(setopt eldoc-echo-area-use-multiline-p nil)

(defun my/eglot-format-on-save ()
  "Format the buffer before saving if Eglot supports formatting."
  (when (and (eglot-managed-p)
             (eglot-server-capable :documentFormattingProvider))
    (eglot-format-buffer)))

(use-package eglot
  :ensure nil
  :hook ((python-ts-mode     . eglot-ensure)
         (rust-ts-mode       . eglot-ensure)
         (typescript-ts-mode . eglot-ensure)
         (tsx-ts-mode        . eglot-ensure)
         (c-ts-mode          . eglot-ensure)
         (c++-ts-mode        . eglot-ensure)
         (gfm-mode           . eglot-ensure)
         (eglot-managed-mode . (lambda ()
                                 (add-hook 'before-save-hook #'my/eglot-format-on-save nil t))))
  :custom
  (eglot-autoshutdown t)
  (eglot-extend-to-xref t)
  :config
  ;; Python: ty (type checking & completion) + ruff (linting & formatting)
  (add-to-list 'eglot-server-programs
               '((python-mode python-ts-mode)
                 . ("rass" "--" "ty" "server" "--" "ruff" "server")))
  ;; TypeScript / TSX: ts-ls (types & completion) + oxlint (linting) + oxfmt (formatting)
  (add-to-list 'eglot-server-programs
               '((typescript-ts-mode tsx-ts-mode)
                 . ("rass" "--" "typescript-language-server" "--stdio"
                    "--" "oxlint" "--lsp"
                    "--" "oxfmt" "--lsp")))
  ;; Markdown: oxfmt (formatting)
  (add-to-list 'eglot-server-programs
               '(((gfm-mode :language-id "markdown")
                  (markdown-mode :language-id "markdown"))
                 . ("oxfmt" "--lsp")))
  :bind (:map eglot-mode-map
              ("C-c l a" . eglot-code-actions)
              ("C-c l r" . eglot-rename)
              ("C-c l f" . eglot-format)))

(use-package flymake
  :ensure nil
  :custom
  (flymake-show-diagnostics-at-end-of-line 'short)
  :bind (:map flymake-mode-map
              ("M-n"     . flymake-goto-next-error)
              ("M-p"     . flymake-goto-prev-error)
              ("C-c d b" . flymake-show-buffer-diagnostics)
              ("C-c d p" . flymake-show-project-diagnostics)))

;;; Markdown
(use-package markdown-mode
  :ensure t
  :mode (("\\.md\\'"       . gfm-mode)
         ("\\.markdown\\'" . gfm-mode))
  :hook (gfm-mode . display-line-numbers-mode)
  :custom
  (markdown-fontify-code-blocks-natively t)
  :config
  (dolist (pair '(("rust"       . rust-ts-mode)
                  ("ts"         . typescript-ts-mode)
                  ("typescript" . typescript-ts-mode)
                  ("tsx"        . tsx-ts-mode)
                  ("json"       . json-ts-mode)
                  ("yaml"       . yaml-ts-mode)
                  ("yml"        . yaml-ts-mode)
                  ("toml"       . toml-ts-mode)))
    (add-to-list 'markdown-code-lang-modes pair)))


(provide 'init-lsp)
