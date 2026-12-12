{
  flake.modules.nixos.development = { pkgs, ... }: {
    nix.settings = {
      extra-substituters = [ "https://cache.numtide.com" ];
      extra-trusted-public-keys = [ "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" ];
    };

    environment.systemPackages = [ pkgs.bubblewrap ];
  };

  flake.modules.darwin.development = {
    nix.settings = {
      extra-substituters = [ "https://cache.numtide.com" ];
      extra-trusted-public-keys = [ "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" ];
    };
  };

  flake.modules.homeManager.development =
    { inputs, pkgs, ... }:
    let
      agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      home.packages = [
        agents.codex
        agents.chatgpt
        pkgs.nh
        pkgs.nixd
        pkgs.nixfmt
      ];
      home.persist.directories = [
        ".cmake"
        ".codex"
      ];
    };
}
