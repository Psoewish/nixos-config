{
  outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (import ./den.nix);

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-lib.follows = "nixpkgs";

    deploy-rs.url = "github:serokell/deploy-rs";

    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
    den.url = "github:denful/den";
    import-tree.url = "github:denful/import-tree";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    mangowm.url = "github:mangowm/mango";
    mangowm.inputs.nixpkgs.follows = "nixpkgs";

    umbriel.url = "github:noctalia-dev/umbriel/cachix";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    luciole.url = "github:noctalia-dev/luciole/cachix";

    helium.url = "github:oxcl/nix-flake-helium-browser";

    nix-alien.url = "github:thiagokokada/nix-alien";
    nix-alien.inputs.nixpkgs.follows = "nixpkgs";
    nix-alien.inputs.nix-index-database.follows = "nix-index-database";

    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

    helix-plugins.url = "github:maxschipper/helix-plugins-nix";
    helix-plugins.inputs.nixpkgs.follows = "nixpkgs";

    sf-fonts.url = "github:fark1/sf-family-nix";
    sf-fonts.inputs.nixpkgs.follows = "nixpkgs";

    curseforge.url = "github:spitfire05/curseforge-appimage-nix";
    curseforge.inputs.nixpkgs.follows = "nixpkgs";
  };
}
