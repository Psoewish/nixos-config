{inputs, ...}: {
  den.aspects.luciole = {
    nixos = {
      imports = [inputs.luciole.nixosModules.default];
      services.gvfs.enable = true;
      programs.luciole.enable = true;
    };
  };
}
