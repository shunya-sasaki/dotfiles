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
  ;; lualine風にセグメントの左右配置を組み替える
  ;; 左: バー / モード / ファイル名 / Gitブランチ / Flymake診断
  ;; 右: LSP / 文字コード・改行 / 言語アイコン / 進捗%・行:列
  (doom-modeline-def-modeline 'main
    '(bar modals matches buffer-info vcs check)
    '(misc-info lsp buffer-encoding major-mode process buffer-position))
  (doom-modeline-set-main-modeline t))

;; テーマ読み込み後に適用するFace調整の例
(with-eval-after-load 'doom-modeline
  ;; モードラインの枠線を消してフラットにする
  (set-face-attribute 'mode-line nil :box nil)
  (set-face-attribute 'mode-line-inactive nil :box nil)
  ;; アクティブウィンドウ左端のバーをブルー系（Tokyo Night風）にする
  (set-face-attribute 'doom-modeline-bar nil :background "#7aa2f7"))

(provide 'init-modeline)
