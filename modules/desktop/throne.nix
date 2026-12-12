{
  flake.modules.nixos.desktop = {
    programs.throne = {
      enable = true;
      tunMode.enable = true;
    };
  };

  flake.modules.darwin.desktop = {
    homebrew.casks = [ "throneproj/tap/throne" ];
  };
}
