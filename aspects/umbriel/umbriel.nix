{
  den,
  inputs,
  ...
}: {
  den.aspects.umbriel = {
    includes = [den.aspects.umbriel._];
    nixos = {
      imports = [inputs.umbriel.nixosModules.default];
      programs.umbriel.enable = true;
      services.oo7.enable = true;
    };
    homeManager = {
      imports = [inputs.umbriel.homeModules.default];
      programs.umbriel.enable = true;
    };
  };
}
