{inputs, ...}: {
  den.aspects.gaming.curseforge = {
    nixos = {
      imports = [inputs.curseforge.nixosModules.default];
      programs.curseforge.enable = true;
    };
  };
}
