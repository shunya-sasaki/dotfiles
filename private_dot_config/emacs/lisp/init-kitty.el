;;; -*- lexical-binding: t; -*-

(use-package kitty-graphics
  :vc (:url "https://github.com/cashmeredev/kitty-graphics.el" :rev :newest)
  :config
;  (setq kitty-graphics-preferred-protocol 'kitty)
  (setq kitty-graphics-preferred-protocol 'kitty)
  (kitty-graphics-setup))

(setq kitty-graphics-max-width 40)
(setq kitty-graphics-max-height 20)

(provide 'init-kitty)
