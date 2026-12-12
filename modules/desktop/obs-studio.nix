{
  flake.modules.nixos.desktop = { pkgs, ... }: {
    programs.obs-studio = {
      enable = true;
      package = pkgs.obs-studio.override { cudaSupport = true; };
    };
  };
}
