;; -*- lexical-binding: t; -*-

(setq package-enable-at-startup nil)

(setq gc-cons-threshold (* 50 1000 1000))

(add-to-list 'load-path "~/repos/built-from-source/org-mode/lisp")
(require 'org-loaddefs)

(setq use-dialog-box nil)

(setq vc-follow-symlinks t)

(org-babel-load-file
 (expand-file-name "emacs.org" user-emacs-directory))
