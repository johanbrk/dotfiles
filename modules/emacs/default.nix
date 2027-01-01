{inputs, ...}: {
  modules.emacs.nixos = {...}: {
    # Declare emacs system overlay.
    nixpkgs.overlays = [
      inputs.emacs-overlay.overlays.default
    ];

    # Override emacs overlay to github mirror due to upstream issues.
    nixpkgs.config.gitConfig = {
      url."https://github.com/emacsmirror/emacs".insteadOf = [
        "https://https.git.savannah.gnu.org/git/emacs"
      ];
    };
  };

  modules.emacs.home = {pkgs, ...}: {
    # Enable emacs background service.
    services.emacs = {
      enable = true;
      defaultEditor = true;
    };

    home.packages = [
      (pkgs.texlive.withPackages (ps: [ ps.scheme-medium ]))
    ];

    # Emacs directories to persist.
    home.persistence."/persistent" = {
      directories = [ ".config/emacs/elpa" ];

      files = [
        ".config/emacs/.mc-lists.el" # Multiple cursor function rules.
        ".config/emacs/bookmarks"    # Saved bookmarks.
      ];
    };

    # Main gui text editor.
    programs.emacs = {
      enable = true;

      extraPackages = epkgs: with epkgs; [
        # Navigation and selection plugins for Emacs.
        avy
        consult
        vertico
        embark
        embark-consult
        expand-region
        orderless
        move-text
        beframe
        phi-search

        # Integration with direnv.
        envrc

        # Language modes.
        idris2-mode
        nael
        haskell-mode
        nix-ts-mode
        markdown-mode
        nushell-mode
        uiua-ts-mode
        bqn-mode
        j-mode
        racket-mode
        fennel-mode
        treesit-grammars.with-all-grammars
        fuel

        # Code completion plugins.
        corfu
        tempel

        # Editing plugins.
        wgrep
        multiple-cursors

        # Documentation plugins.
        marginalia
        eldoc-box
        consult-hoogle

        # Terminal related packages.
        eat
        kkp
        eshell-syntax-highlighting

        # Git.
        magit
        magit-delta
        git-gutter

        # Misc.
        zoom
        pandoc-mode
        vundo
        try
        pdf-tools

        # Debugging protocol.
        dape

        # Latex.
        auctex
        cdlatex
        org-fragtog
        anki-editor

        # Themes.
        base16-theme
        org-superstar
        ligature
      ];

      package = (pkgs.emacs-igc.overrideAttrs (prev: {
        configureFlags = (prev.configureFlags or []) ++ [
          "--without-compress-install"
          "--without-gconf"
          "--enable-link-time-optimization"
        ];

        makeFlags = (prev.makeFlags or []) ++ [
          "CFLAGS=-O3 -march=x86-64-v3 -fgcse-las -fgcse-sm -pipe -fno-semantic-interposition"
        ];
      }));
    };

    # Copy Emacs elisp configuration into its appropriate folder.
    xdg.configFile."emacs" = {
      source = ./emacs.d;
      recursive = true;
    };
  };
}
