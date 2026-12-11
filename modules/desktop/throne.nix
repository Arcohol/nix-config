{
  flake.modules.nixos.desktop = {
    programs.throne = {
      enable = true;
      tunMode.enable = true;
    };
  };
}
