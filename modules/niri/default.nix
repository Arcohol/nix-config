{
  flake.modules.nixos.niri = { pkgs, ... }: {
    environment.variables.NIXOS_OZONE_WL = "1";

    environment.systemPackages = with pkgs; [
      xwayland-satellite
      brightnessctl
      swaybg
      nautilus
      pwvucontrol
    ];

    programs.niri.enable = true;
    services.displayManager.gdm.enable = true;

    programs.nautilus-open-any-terminal = {
      enable = true;
      terminal = "foot";
    };

    services.gvfs.enable = true;

    xdg.terminal-exec = {
      enable = true;
      settings = {
        niri = [ "foot.desktop" ];
      };
    };
  };

  flake.modules.homeManager.niri = { lib, pkgs, ... }: {
    dconf.settings = {
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
        font-name = "sans-serif 12";
      };
    };

    xdg.configFile."niri/config.kdl".source = ./config.kdl;
    xdg.configFile."niri/lock" = {
      executable = true;
      text = lib.mkDefault ''
        #!${pkgs.runtimeShell}
        ${pkgs.swaylock}/bin/swaylock -f -i ~/Pictures/wallpaper.jpg
      '';
    };
    home.file."Pictures/wallpaper.jpg".source = ./wallpaper.jpg;

    programs.swaylock.enable = true;
    services.swayidle = {
      enable = true;
      # Keep the screen-off timer running while the lock script waits for unlock.
      extraArgs = [ ];
      events.lock = "~/.config/niri/lock";
      timeouts = [
        {
          timeout = 600;
          command = "~/.config/niri/lock";
        }
        {
          timeout = 660;
          command = "${pkgs.niri}/bin/niri msg action power-off-monitors";
          resumeCommand = "${pkgs.niri}/bin/niri msg action power-on-monitors";
        }
      ];
    };
  };
}
