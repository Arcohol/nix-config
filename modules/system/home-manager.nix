{
  flake.modules.nixos.system = { inputs, ... }: {
    imports = [ inputs.home-manager.nixosModules.home-manager ];
    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.extraSpecialArgs = { inherit inputs; };
  };

  flake.modules.darwin.system = { inputs, ... }: {
    imports = [ inputs.home-manager.darwinModules.home-manager ];
    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.extraSpecialArgs = { inherit inputs; };
  };

  flake.modules.homeManager.system = {
    programs.home-manager.enable = true;
    home.username = "arcohol";
    home.stateVersion = "27.05";
  };
}
