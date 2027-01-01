{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixpkgs-patcher.url = "github:gepbird/nixpkgs-patcher";

    # Use nixpkgs-patch-* for both platforms, or nixpkgs-{linux,darwin}-patch-* for one.
    # Pin both commits so updates cannot follow new PR revisions.
    # Remove when nixos-unstable includes https://github.com/NixOS/nixpkgs/pull/607742
    nixpkgs-darwin-patch-microsoft-gsl = {
      url = "https://github.com/NixOS/nixpkgs/compare/274c7cf73c55fb4710e3e49d19d8b75cd2a936ee...0d33ca43f4e1d07a4f9d4988bffa8bbed54cee5a.diff";
      flake = false;
    };

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    preservation.url = "github:nix-community/preservation";

    nix-darwin.url = "github:nix-darwin/nix-darwin/";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    flake-parts.url = "github:hercules-ci/flake-parts";

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  outputs =
    { nixpkgs, flake-parts, ... }@inputs:
    let
      inherit (nixpkgs) lib;
      nixFilesIn = dir: lib.filter (f: lib.hasSuffix ".nix" f) (lib.filesystem.listFilesRecursive dir);
    in
    flake-parts.lib.mkFlake { inherit inputs; } { imports = nixFilesIn ./modules; };
}
