{...}: {
  modules.core.nixos = {inputs, pkgs, ...}: {
    environment.systemPackages =
      let system = pkgs.stdenv.hostPlatform.system; in [
        # Nix alien for external binaries support.
        inputs.nix-alien.packages.${system}.nix-alien
        pkgs.nix-tree           # General nix discovery.
      ];

    # Enable cache so commands like apropos work.
    documentation.man.cache = {
      enable = true;
      generateAtRuntime = true;
    };
  };

  modules.core.home = {...}: {
    # Man page caches for programs installed using home-manager.
    programs.man.generateCaches = true;

    # Indexing for the NixOS store.
    programs.nix-index.enable = true;
  };
}
