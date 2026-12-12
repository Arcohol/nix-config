{ config, ... }:
let
  inherit (config.flake) modules;
in
{
  flake.modules.darwin."hosts/highball" = { pkgs, ... }: {
    imports = with modules.darwin; [
      system
      desktop
      development
    ];

    home-manager.users.arcohol.imports = with modules.homeManager; [
      system
      desktop
      development
    ];

    nixpkgs.hostPlatform = "aarch64-darwin";
    networking.hostName = "highball";

    system.primaryUser = "arcohol";
    users.users.arcohol = {
      uid = 501;
      shell = pkgs.fish;
      home = "/Users/arcohol";
    };
    users.knownUsers = [ "arcohol" ];

    system.stateVersion = 7;
  };
}
