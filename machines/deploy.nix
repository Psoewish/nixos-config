{
  inputs,
  lib,
  ...
}: let
  system = "x86_64-linux";
  pkgs = import inputs.nixpkgs {inherit system;};
  deployPkgs = import inputs.nixpkgs {
    inherit system;
    overlays = [
      inputs.deploy-rs.overlays.default
      (self: super: {
        deploy-rs = {
          inherit (pkgs) deploy-rs;
          lib = super.deploy-rs.lib;
        };
      })
    ];
  };
in {
  flake.deploy.nodes =
    lib.mapAttrs (hostname: host: {
      inherit hostname;
      profiles.system = {
        user = "root";
        path = deployPkgs.deploy-rs.lib.activate.nixos host;
      };
    })
    inputs.self.nixosConfigurations;
}
