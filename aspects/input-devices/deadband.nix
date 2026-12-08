{inputs, ...}: {
  den.aspects.input-devices.gamesir = {
    nixos = {
      imports = [inputs.deadband-nix.nixosModules.default];
      programs.deadband.enable = true;
    };
  };
}
