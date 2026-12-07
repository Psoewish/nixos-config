{ inputs, ... }: {
  den.aspects.shell.tools.nix-index = {
    nixos = {
      programs.nix-ld.enable = true;
    };

    homeManager = {
      imports = [ inputs.nix-index-database.homeModules.default ];
      programs = {
        nix-index.enable = true;
        nix-index-database.comma.enable = true;
      };
    };
  };
}
