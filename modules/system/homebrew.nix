{
  flake.modules.darwin.system = {
    homebrew = {
      enable = true;
      enableFishIntegration = true;
    };
  };
}
