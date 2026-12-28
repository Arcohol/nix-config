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

    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia = {
      open = true;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
    };

    users = {
      mutableUsers = false;
      users = {
        root = {
          hashedPassword = "$y$j9T$vSvLFEcOBGecrJQlT4ode0$INddBaz2k6s5R85fiq3aoP1NruLEWtUhUo154xM/Q4/";
          shell = pkgs.fish;
        };

        arcohol = {
          hashedPassword = "$y$j9T$NixLAOqi3kfpJ0BL7UPas1$7Hd3OC9ycKWWuYeeapZPUgjUA7.hrU/nljQbMdmVVs8";
          isNormalUser = true;
          extraGroups = [
            "wheel"
            "networkmanager"
            "dialout"
          ];
          shell = pkgs.fish;
        };
      };
    };

    system.stateVersion = "27.05";
  };
}
