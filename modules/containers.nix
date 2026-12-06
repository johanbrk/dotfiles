{...}: {
  modules.containers.nixos = {...}: {
    virtualisation.podman = {
      enable = true;
      dockerCompat = true;
    };
  };

  modules.containers.home = {pkgs, ...}: {
    home.packages = with pkgs; [
      distroshelf
      podman podman-tui
    ];

    programs.distrobox = {
      enable = true;
    };
  };
}
