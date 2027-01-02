;;; -*- lexical-binding: t; -*-

(use-package org
  :ensure nil
  :bind (("C-c a" . org-agenda)
         ("C-c c" . org-capture))
  :custom
  (org-startup-indented t)
  (org-hide-leading-stars t)
  (org-startup-folded 'nofold)
  (org-return-follows-link t)
  (org-log-done 'time)
  (org-src-fontify-natively t)
  (org-src-tab-acts-natively t)
  (org-edit-src-content-indentation 0)
  (org-hide-emphasis-markers t)
  (org-pretty-entities t)
  (org-startup-with-link-previews t)
  (org-image-actual-width '(512))
  (org-todo-keywords
   '((sequence "TODO" "DOING" "|" "DONE")))
  (org-babel-python-command "uv run python")
  (org-agenda-files '("~/.org/")))

  
(use-package org-modern
  :ensure t
  :hook (org-mode . org-modern-mode)
  :custom
  (org-modern-table nil)
  (org-modern-checkbox '((?X . "󰱒")
                         (?- . "")
                         (?\s . "󰄱")))
  (org-modern-todo-faces
   '(("TODO"  :background "#8b949e" :foreground "#1a1b26" :inverse-video nil :weight bold)
     ("DOING" :background "#7aa2f7" :foreground "#1a1b26" :inverse-video nil :weight bold)
     ("DONE"  :background "#9ece6a" :foreground "#1a1b26" :inverse-video nil :weight bold)))
  )

(use-package org-appear
  :ensure t
  :hook (org-mode . org-appear-mode)
  :custom
  (org-appear-autolinks t))

(use-package calfw
  :ensure t
  :custom
  (calfw-fchar-junction ?┼)
  (calfw-fchar-vertical-line ?│)
  (calfw-fchar-horizontal-line ?─)
  (calfw-fchar-left-junction ?├)
  (calfw-fchar-right-junction ?┤)
  (calfw-fchar-top-junction ?┬)
  (calfw-fchar-top-left-corner ?┌)
  (calfw-fchar-top-right-corner ?┐))

(use-package calfw-org
  :ensure t
  :bind ("C-c o" . calfw-org-open-calendar))

(with-eval-after-load 'org
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((emacs-lisp . t)
     (python . t)
     (shell . t))))
(with-eval-after-load 'ob-python
  (add-to-list 'org-babel-default-header-args:python '(:results . "output")))

(with-eval-after-load 'calfw
  (define-advice color-rgb-to-hex (:around (orig-fn &rest args) calfw-tui-fix)
    (if (< (length args) 3)
        "#000000"
      (apply orig-fn args))))

(with-eval-after-load 'org-indent
  (define-advice org-indent--compute-prefixes (:after (&rest _) tui-space-prefix)
    (when (not (display-graphic-p))
      (dotimes (i (length org-indent--heading-line-prefixes))
        (when-let* ((s (aref org-indent--heading-line-prefixes i)))
          (aset org-indent--heading-line-prefixes i
                (propertize (string-replace "*" " " s) 'face 'org-indent))))))
  (org-indent--compute-prefixes))

(defun my/org-hide-leading-stars-tui ()
  (when (not (display-graphic-p))
    (add-to-list 'font-lock-extra-managed-props 'display)
    (font-lock-add-keywords
     nil
     '(("^\\(\\*+\\)\\* "
        (1 (list 'face nil 'display
                 (make-string (- (match-end 1) (match-beginning 1)) ?\s))
           t)))
     'append)
    (font-lock-flush)))

(add-hook 'org-modern-mode-hook #'my/org-hide-leading-stars-tui)


(with-eval-after-load 'org
  (add-hook 'org-babel-after-execute-hook #'org-link-preview-refresh))

(defun my/org-hide-block-escape-comma (limit)
  (let (found)
    (while (and (not found)
                (re-search-forward "^[ \t]*\\(,\\),*\\(?:\\*\\|#\\+\\)" limit t))
      (when (save-match-data
              (org-in-block-p '("src" "example")))
        (setq found t)))
    found))

(with-eval-after-load 'org
  (add-hook 'org-mode-hook
            (lambda ()
              (add-to-list 'font-lock-extra-managed-props 'display)
              (font-lock-add-keywords
               nil
               '((my/org-hide-block-escape-comma
                  (1 '(face nil display "") t)))
               'append))))

(provide 'init-org)
