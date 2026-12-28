{
  flake.modules.nixos.system = {
    programs.fish = {
      enable = true;
      interactiveShellInit = ''
        set -g fish_greeting
      '';
    };

    programs.gnupg.agent.enable = true;
    programs.tmux.enable = true;
  };

  flake.modules.darwin.system = {
    programs.fish = {
      enable = true;
      interactiveShellInit = ''
        set -g fish_greeting
      '';
    };
  };

  flake.modules.homeManager.system = { lib, pkgs, ... }: {
    home.packages = with pkgs; [
      unzip
      p7zip
      ffmpeg
      neovim
      screen
      gh
      jq
      ripgrep
      openssh
    ];
    home.sessionVariables.EDITOR = "nvim";
    home.persist.directories = [
      ".local/share/fish"
      {
        directory = ".gnupg";
        mode = "0700";
      }
    ];

    programs.fish.enable = true;
    programs.starship = {
      enable = true;
      presets = [ "plain-text-symbols" ];
    };
    programs.gpg.enable = true;
    services.ssh-agent.enable = pkgs.stdenv.hostPlatform.isDarwin;
    programs.man.generateCaches = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin false;
  };
}
