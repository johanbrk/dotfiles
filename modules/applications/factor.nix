{...}: {
  modules.factor-lang.home = {pkgs, ...}: {
    home.packages = [
      pkgs.factor-lang
    ];

    # Save user vocabularies.
    home.persistence."/persistent" = {
      directories = [ ".local/share/factor/vocabularies" ];
    };

    home.file.".factor-roots".text = "~/.local/share/factor/vocabularies";
  };
}
