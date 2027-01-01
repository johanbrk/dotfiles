{...}: {
  modules.waybar.nixos = {...}: {
  programs.waybar.enable = true;
  };

  modules.waybar.home = {config, pkgs, ...}: {
    programs.waybar = {
      enable = true;
      style = builtins.readFile ./style.css; # Need to read file to work with stylix.

      settings = {
        mainBar = let workspace_icons = {
          urgent = "";
          active = "";
          default = "";
        }; in {
          layer = "top";
          modules-left = [ "ext/workspaces" "custom/mango_keymode" ];
          modules-center = [ "clock" ];
          modules-right = [ "tray" "idle_inhibitor" "wireplumber" "network" "battery" "custom/power" ];

          margin = "3 5 0 5";

          "clock" = {
            format = "{:%R - %d.%m.%Y}";
            tooltip-format = "{calendar}";
          };

          "custom/mango_keymode" = {
              exec = "${config.waybar.mangoKeymode}/bin/mmsgKeymode";
              format = " {}";
            };

          "ext/workspaces" = {
            format = "{icon}";
            format-icons = workspace_icons;
          };

          idle_inhibitor = {
            format = "{icon}";

            format-icons = {
              activated = "";
              deactivated = "";
            };
          };

          network = {
            format-wifi = "{signalStrength}% ";
            format-ethernet = "{ipaddr}/{cidr}";
            format-disconnected = "Disconnected";

            tooltip-format-wifi = "{essid}";
          };

          wireplumber = {
            format = "{volume}% {icon}";
            format-muted = "";
            format-icons = ["" "" ""];
          };

          battery = {
            format = "{capacity}% {icon}";
            format-icons = with config.lib.stylix.colors; [
              "<span color=\"#${base08}\"></span>"
              "<span color=\"#${base0A}\"></span>"
              ""
              ""
              "<span color=\"#${base0B}\"></span>"
            ];
          };

          "custom/power" = {
            format = "";
            tooltip = false;
            on-click = "${pkgs.systemd}/bin/systemctl poweroff --now";
          };
        };
      };
    };
  };
}
