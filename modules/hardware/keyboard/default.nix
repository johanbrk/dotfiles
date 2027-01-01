{...}: {
  modules.kanata.nixos = {...}: {
    # Kanata is my main keyboard remapping tool.
    services.kanata = {
      enable = true;

      keyboards.myLayout = {
        config = builtins.readFile ./config.kbd;

        extraDefCfg = ''
          process-unmapped-keys yes
          concurrent-tap-hold yes
        '';
      };
    };
  };

  modules.kanata.home = {...}: {
    # Setup Hyper and Meta, noting that kitty is a bit finicky
    # with how modifier parts are assigned.
    home.file.".config/xkb/symbols/custom_hyper_alt".text = ''
    partial modifier_keys
    xkb_symbols "hyper_alt" {
        modifier_map None { <LVL5>, ISO_Level5_Shift, <LVL3>, ISO_Level3_Shift, <META>, Meta_L, Meta_R };
        replace key <FK16> { [ Hyper_L ] };
        replace key <HYPR> { [ Hyper_L ] };
        modifier_map Mod3 { <FK16>, <HYPR>, Hyper_L };

        replace key <FK17> { [ Meta_L ] };
        modifier_map Mod5 { <FK17>, Meta_L };

        replace modifier_map Mod1 { <LALT>, <RALT>, Alt_L, Alt_R };
    };
    '';

    home.file.".config/xkb/rules/evdev".text = ''
    ! include %S/evdev

    ! option = symbols
      custom:hyper_alt = +custom_hyper_alt(hyper_alt)
    '';

    home.keyboard.options = [ "custom:hyper_alt" ];
  };

  modules.XCompose.home = {...}: {
    # Compose file.
    home.file.".XCompose" = {
      source = ./XCompose;
    };
  };

  modules.espanso.nixos = {pkgs, ...}: {
    services.espanso = {
      enable = true;
      package = pkgs.espanso-wayland;
    };
  };

  modules.espanso.home = {pkgs, ...}: let yamlFormat = pkgs.formats.yaml {}; in {
    xdg.configFile."espanso/config/default.yml".source =
      yamlFormat.generate "espanso-config-default" {
        undo_backspace = true;

        toggle_key = "RIGHT_ALT";
        search_shortcut = "CTRL+ALT+META+SPACE";

        inject_delay = 5;
        pre_paste_delay = 100;
      };

    # Language accents.
    xdg.configFile."espanso/match/accents.yml".source =
      yamlFormat.generate "espanso-config-accents.yml" {
        matches = [
          { trigger = ":ss";  replace = "ß"; }
          { trigger = ":u\""; replace = "ü"; }
          { trigger = ":U\""; replace = "Ü"; }
          { trigger = ":a\""; replace = "ä"; }
          { trigger = ":A\""; replace = "Ä"; }
          { trigger = ":o\""; replace = "ö"; }
          { trigger = ":O\""; replace = "Ö"; }
        ];
      };

    # Website related configuration.
    xdg.configFile."espanso/match/web.yml".source =
      yamlFormat.generate "espanso-config-web.yml" {
        matches = [
          # Most search engines use this same pattern to restrict searches to a website.
          { trigger = ":swom";  replace = "site:www.$|$.com"; }
        ];
      };
  };
}
