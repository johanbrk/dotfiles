;; -*- lexical-binding: t; -*-

;; Use eglot as my lsp manager.
(use-package eglot
  :config
  (defun my/eglot-dwim ()
    "Enable eglot if it is not enabled, otherwise reconnect."
    (interactive)
    (if (eglot-managed-p)
        (call-interactively #'eglot-reconnect)
      (call-interactively #'eglot)))

  :custom
  (eglot-autoshutdown t) ; shutdown language server after closing last file.
  (eglot-confirm-server-initiated-edits nil) ; allow edits without confirmation.

  :bind ("C-c e c" . my/eglot-dwim)

  :hook (eglot-managed-mode . (lambda () (eglot-inlay-hints-mode -1))))

;; Envrc automatically loads direnv environments in a per-buffer basis.
(use-package envrc
  :hook (after-init . envrc-global-mode))

(use-package dape
  :config (dape-many-windows 0))

;; Haskell mode configuration.
(use-package haskell-mode)

;; Ligatures support for Emacs.
(use-package ligature
  :hook
  (prog-mode
   . (lambda () (when (display-graphic-p)
             (ligature-mode 1))))

  :config
  (ligature-set-ligatures
   'prog-mode '("www" "**"  "***" "**/" "*>"  "*d/"  "\\\\" "{-"   "::"  ":::"
                ":="  "!!"  "!="  "!==" "-}"  "----" "-->"  "->"   "->>" "-<"
                "-<<" "-~"  "#{"  "#["  "##"  "###"  "####" "#("   "#?"  "#_"
                "#_(" ".-"  ".="  ".."  "..<" "..."  "?="   "??"   ";;"  "/*" "/**"
                "/="  "/==" "/>"  "//"  "///" "&&"   "||"   "||="  "|="  "|>" "^="
                "++"  "+++" "+>"  "=:=" "=="  "==="  "==>"  "=>"   "=>>" "<=" "$>"
                "=<<" "=/=" ">-"  ">="  ">=>" ">>"   ">>-"  ">>="  ">>>" "<*"
                "<*>" "<|"  "<|>" "<$"  "<$>" "<!--" "<-"   "<--"  "<->" "<+"
                "<+>" "<="  "<==" "<=>" "<=<" "<>"   "<<"   "<<-"  "<<=" "<<<"
                "<~"  "<~~" "</"  "</>" "~@"  "~-"   "~>"   "~~"   "~~>" "%%")))

;; More language modes.
(use-package nix-ts-mode :mode "\\.nix\\'")
(use-package idris2-mode)
(use-package racket-mode)

(use-package fennel-mode)

;; Install mode for lean4 proof assistant.
(use-package nael
  ;; Add hooks for lean4 files.
  :hook (nael-mode . abbrev-mode))

(use-package pdf-tools)

(use-package fuel
  :config
  ;; Redirect fuel to the correct factor directory.
  (when-let* ((factor-bin (file-truename (executable-find "factor"))))
    (setq fuel-listener-factor-binary factor-bin)
    (setq fuel-factor-root-dir (expand-file-name "../../lib/factor" factor-bin))))

;; Uiua mode.
(use-package uiua-ts-mode :mode "\\.ua\\'")

;; Remove Fira Code fonts when programming in BQN.
(use-package bqn-mode
  :custom (bqn-glyph-map-modifier "A-")
  :hook (bqn-mode . (lambda () (text-scale-set 2))))

;; Mode for kanata keyboard configuration.
(use-package kanata-kbd-mode
  :vc (:url "https://github.com/chmouel/kanata-kbd-mode/" :rev :newest))

(use-package janet-ts-mode
  :vc (:url "https://github.com/sogaiu/janet-ts-mode" :rev :newest))

(use-package j-mode
  ;; Change the binary name for the J programming language.
  :custom (j-console-cmd "jconsole")

  ;; Change default font colors for J.
  :custom-face
  (j-other-face ((t (:inherit font-lock-punctuation-face :foreground unspecified))))
  (j-verb-face ((t (:inherit font-lock-function-name-face :foreground unspecified))))
  (j-adverb-face ((t (:inherit font-lock-builtin-face :foreground unspecified))))
  (j-conjunction-face ((t (:inherit font-lock-keyword-face :foreground unspecified))))

  :hook (inferior-j-mode
         . (lambda ()
             (setq-local comint-indirect-setup-function #'j-mode)
             (setq-local comint-use-prompt-regexp            nil)
             (setq-local comint-highlight-input              nil)
             (comint-fontify-input-mode))))

