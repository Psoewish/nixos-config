{
  outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (import ./den.nix);

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-lib.follows = "nixpkgs";

    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
    den.url = "github:denful/den";
    import-tree.url = "github:denful/import-tree";

    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    umbriel.url = "github:noctalia-dev/umbriel/cachix";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    luciole.url = "github:noctalia-dev/luciole/cachix";

    helium.url = "github:oxcl/nix-flake-helium-browser";

    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

    helix-plugins.url = "github:maxschipper/helix-plugins-nix";
    helix-plugins.inputs.nixpkgs.follows = "nixpkgs";

    curseforge.url = "github:spitfire05/curseforge-appimage-nix";
    curseforge.inputs.nixpkgs.follows = "nixpkgs";

    deadband-nix.url = "github:psoewish/deadband-nix";
    deadband-nix.inputs.nixpkgs.follows = "nixpkgs";
  };
}
