{...}: {
  modules.shell.home = {...}: {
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
  };
}
