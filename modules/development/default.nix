{
  flake.modules.homeManager.development = { pkgs, ... }: {
    home.packages = with pkgs; [
      nh
      nixd
      nixfmt
    ];
  };
}
