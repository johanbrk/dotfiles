
{...}: {
  modules.browsers.home = {pkgs, inputs, ...}: {
    home.packages = [
      # Brave Origin with desktop sandboxing.
      (pkgs.mkBwrapper ( {config, ...}: {
        imports = [ pkgs.bwrapperPresets.desktop ];

        app = {
          package = pkgs.brave-origin;
          runScript = "brave-origin";
        };

        sockets.x11 = false;
        mounts.readWrite = [ "$HOME" "$HOME/.config/BraveSoftware/Brave-Origin" ];

        fhsenv.performDesktopPostInstall = false;
      }))
    ];

    # Browser state directory paths.
    home.persistence."/persistent".directories = [
      ".librewolf"
      ".config/BraveSoftware/Brave-Origin"
    ];

    programs.librewolf = {
      enable = true;
      package = pkgs.mkBwrapper {
        imports = [ pkgs.bwrapperPresets.desktop ];

        app = {
          id = "io.gitlab.librewolf-community";

          package = pkgs.librewolf;
          runScript = "librewolf";
        };

        sockets.x11 = false;
        sockets.cups = true;

        mounts.readWrite = [ "$HOME/.librewolf" ];

        # Fix librewolf multiple instances issue due to a lack of permissions.
        dbus.session.owns = [
          "io.gitlab.librewolf.*"
          "io.gitlab.firefox.*"
          "org.mpris.MediaPlayer2.firefox.*"
        ];

        dbus.session.talks = [ "org.gtk.vfs.*" ];
      };

      profiles.default = {
        isDefault = true;

        # 'about:config' settings should be set here since they can be ignored
        # when set globally.
        settings = {
          "browser.tabs.inTitlebar" = 2;
          "browser.toolbars.bookmarks.visibility" = "never";

          "sidebar.verticalTabs" = false;
          "sidebar.visibility" = "hide-sidebar";

          "webgl.disabled" = false;
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

          "privacy.resistFingerprinting.letterboxing" = true;
          "extensions.autoDisableScopes" = 0;
        };

        extensions.packages =
          with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
            ublock-origin
            canvasblocker
            tridactyl
            localcdn
            numatrix
            auto-tab-discard
            libredirect
          ];

        # Override minimum window size.
        userChrome = "html { min-width: 0 !important; }";
      };
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        # Set librewolf as the default browser.
        "text/html" = "librewolf.desktop";
        "x-scheme-handler/http" = "librewolf.desktop";
        "x-scheme-handler/https" = "librewolf.desktop";
      };
    };
  };
}
