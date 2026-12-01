{inputs, ...}: {
  den.aspects.noctalia.nixos = {pkgs, ...}: {
    imports = [inputs.noctalia.nixosModules.default];
    environment.systemPackages = with pkgs; [(python3.withPackages (ps: with ps; [tomlkit]))];
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
      systemd.enable = true;
    };
  };
}
