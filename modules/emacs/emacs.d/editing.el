;; -*- lexical-binding: t; -*-

;; Embark provides actions on buffer targets.
(use-package embark
  :bind* ("C-;"   . embark-act)
  :bind
  ("C-."   . embark-dwim)
  ("C-h B" . embark-bindings)

  ;; Add custom variable for embark indicator.
  :custom (embark-indicators '(embark-minimal-indicator
			       embark-highlight-indicator
			       embark-isearch-highlight-indicator)))

;; Add embark consult integration.
(use-package embark-consult
  :hook (embark-collect-mode . consult-preview-at-point-mode))

;; Add multiple cursor functionality to Emacs.
(use-package multiple-cursors
  :bind
  ("C-c M" . 'mc/edit-lines)

  ("C->" . 'mc/mark-next-like-this)
  ("C-<" . 'mc/mark-previous-like-this)
  ("C-c C-<" . 'mc/mark-all-like-this)

  ("C-:" . 'mc/mark-all-dwim)

  ;; Reverse regions, which acts like transpose-regions for 2 regions.
  (:map mc/keymap ("M-T" . mc/reverse-regions)))

;; Isearch alternative that works with multiple-cursors.
(use-package phi-search
  :after multiple-cursors
  :bind (:map mc/keymap
         ("C-s" . phi-search)
         ("C-r" . phi-search-backwards)))

;; Wgrep is a powerful grep editing plugin.
(use-package wgrep)

;; This package provides semantic region expansion.
(use-package expand-region
  :config
  :bind
  ("C-=" . er/expand-region)
  ("C-_" . er/contract-region))

;; An undo-tree for Emacs.
(use-package vundo
  :bind ("C-c u" . vundo))

(use-package move-text
  :config (move-text-default-bindings))

;; Lightweight templating system.
(use-package tempel
  :custom (tempel-path (expand-file-name "templates/*.eld" user-emacs-directory))

  :init
  (defun my/tempel-setup-capf ()
    "Setup tempel as the priority expansion in the local capf."
    (setq-local completion-at-point-functions (cons 'tempel-expand completion-at-point-functions)))

  :hook ((prog-mode text-mode eglot-managed-mode) . my/tempel-setup-capf)

  :bind (:map tempel-map
              ("TAB"   . tempel-next)
              ("S-TAB" . tempel-previous)))

