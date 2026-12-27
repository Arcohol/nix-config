{ config, ... }:
let
  inherit (config.flake) modules;
in
{
  flake.modules.nixos."hosts/merlot" = { config, pkgs, ... }: {
    imports = with modules.nixos; [
      system
      desktop
      niri
      gaming
      development
    ];

    home-manager.users.arcohol.imports = with modules.homeManager; [
      system
      desktop
      niri
      gaming
      development
    ];

    networking.hostName = "merlot";
    boot.kernelModules = [ "nct6775" ];

    # Keep HDMI awake so the monitor doesn't miss short notification sounds.
    services.pipewire.wireplumber.extraConfig."51-hdmi-no-suspend" = {
      "monitor.alsa.rules" = [
        {
          matches = [ { "node.name" = "alsa_output.pci-0000_0a_00.1.hdmi-stereo"; } ];
          actions.update-props."session.suspend-timeout-seconds" = 0;
        }
      ];
    };

    services.openssh = {
      enable = true;
      settings.PasswordAuthentication = false;
      settings.KbdInteractiveAuthentication = false;
    };

    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia = {
      open = true;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
    };

    users = {
      mutableUsers = false;
      users = {
        root = {
          hashedPassword = "$y$j9T$VaQvFqUam/c0UEzl0ngKl/$CyiFN/MyCaoBcEzT7MNrmSxJr.6/q08tPu7be4Sqx7.";
          shell = pkgs.fish;
        };

        arcohol = {
          hashedPassword = "$y$j9T$XYq7YiTT1MU.RK.obCN/81$2EwL2m6ejAx7dP3yoLOEdBf6SzGIhCfitA/ZWx8U489";
          isNormalUser = true;
          extraGroups = [
            "wheel"
            "networkmanager"
            "dialout"
          ];
          shell = pkgs.fish;
          openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOIHS9+5QgJfjis43PQ/UgDLy2ViHHBkHhl+N6f1DGfb highball"
          ];
        };
      };
    };

    system.stateVersion = "27.05";
  };
}
