{
  flake.modules.nixos.development = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.bubblewrap ];
  };

  flake.modules.darwin.development = { };

  flake.modules.homeManager.development = { pkgs, ... }: {
    home.packages = with pkgs; [
      codex
      nh
      nixd
      nixfmt
    ];
    home.persist.directories = [
      ".cmake"
      ".codex"
    ];
  };
}
