{
  flake.modules.nixos.development = { pkgs, ... }: {
    nix.settings = {
      extra-substituters = [ "https://cache.numtide.com?priority=50" ];
      extra-trusted-public-keys = [ "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" ];
    };

    environment.systemPackages = [ pkgs.bubblewrap ];
  };

  flake.modules.darwin.development = {
    nix.settings = {
      extra-substituters = [ "https://cache.numtide.com?priority=50" ];
      extra-trusted-public-keys = [ "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" ];
    };
  };

  flake.modules.homeManager.development =
    {
      inputs,
      lib,
      pkgs,
      ...
    }:
    let
      agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      home.packages = with agents; [
        codex
        chatgpt
      ];
      home.persist.directories = [ ".codex" ];

      # Fuzzel skips pixmaps in Nix profiles.
      xdg.dataFile."icons/chatgpt.png" = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        source = "${agents.chatgpt}/share/pixmaps/chatgpt.png";
      };
    };
}
