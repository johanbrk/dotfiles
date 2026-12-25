;; -*- lexical-binding: t; -*-

(use-package eat
  :hook
  (eshell-load . eat-eshell-mode)
  (eshell-load . eat-eshell-visual-command-mode)

  :bind
  ("C-c s e" . eat)
  ("C-c s s" . eshell)
  ("C-c s c" . comint-run))

;; Syntax highlighting for eshell.
(use-package eshell-syntax-highlighting
  :hook (eshell-mode . eshell-syntax-highlighting-mode))

;; ispell configuration.
(use-package ispell
  :defer t
  :custom
  (ispell-program-name (executable-find "hunspell")) ; Make ispell use hunspell.

  ;; Set default ispell language to english.
  (ispell-dictionary       "en_US")
  (ispell-local-dictionary "en_US")

  ;; Necessary changes to make ispell work with hunspell.
  (spell-local-dictionary-alist
   '("en_US" "[[:alpha:]]" "[^[:alpha:]]" "[']" nil ("-d" "en_US") nil utf-8())))

