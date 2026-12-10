{...}: {
  modules.development.home = {pkgs, ...}: {
    home.packages = with pkgs; [
      nixd markdown-oxide taplo
      typst tinymist
      bash-language-server shellcheck
      vscode-langservers-extracted

      cbqn-replxx bqn386 # BQN and BQN font.
      j uiua

      lean4

      idris2
      idris2Packages.idris2Lsp idris2Packages.pack
    ];

    # Enable direnv to automatically enter nix shell environments.
    programs.direnv = {
      enable = true;
      enableNushellIntegration = true;

      # Nix direnv integration.
      nix-direnv.enable = true;
    };

    # Rizin reverse engineering tool.
    programs.rizin = {
      enable = true;
    };

    # Git configuration.
    programs.git = {
      enable = true;

      settings = {
        pull.rebase = true;
        http.postBuffer = 10485760; # Set git file size limit in bytes.
      };
    };

    programs.tealdeer.enable = true;

    # Cache for tldr short pages for commands and programs.
    home.persistence."/persistent".directories = [ ".cache/tealdeer" ];

    # Use delta for git diff.
    programs.delta = {
      enable = true;
      enableGitIntegration = true;

      options.syntax-theme = "base16-stylix";
    };
  };
}
