{
  den.aspects.common.settings.nixos = {
    nixpkgs.config.allowUnfree = true;
    security.sudo.wheelNeedsPassword = false;
    nix = {
      optimise.automatic = true;
      settings = {
        experimental-features = ["nix-command" "flakes"];
        trusted-users = ["root" "@wheel"];
      };
    };
  };
}
