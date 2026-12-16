{...}: {
  modules.shell.home = {config, ...}: {
    # Nushell is my terminal shell.
    programs.nushell = {
      enable = true;

      # Here I can configure $env.config options.
      settings = {
        show_banner = false;
        edit_mode = "emacs";
        cursor_shape.emacs = "line";
      };

      # Shell alias definitions.
      shellAliases = {
        gst = "git status";
        gdf = "git diff";
        enw = "emacsclient -t";
      };

      extraConfig = "$env.LS_COLORS = (vivid generate stylix)";
    };

    programs.nix-index.enableNushellIntegration = true;

    # Carapace completes command arguments.
    programs.carapace = {
      enable = true;
      enableNushellIntegration = true;
    };

    # Atuin improves the shell's awareness of context in history.
    programs.atuin = {
      enable = true;
      enableNushellIntegration = true;
    };

    # Starship provides a pretty prompt for nushell.
    programs.starship = {
      enable = true;
      enableNushellIntegration = true;
    };

    programs.kitty.settings.shell = "${config.programs.nushell.package}/bin/nu";
  };
}
