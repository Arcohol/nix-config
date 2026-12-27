{
  flake.modules.nixos.desktop = {
    services.pipewire.enable = true;
    services.playerctld.enable = true;
    programs.obs-studio.enable = true;
    programs.yubikey-manager.enable = true;
  };

  flake.modules.darwin.desktop = {
    system.defaults = {
      dock = {
        autohide = true;
        show-recents = false;
        tilesize = 56;
      };
      NSGlobalDomain = {
        AppleICUForce24HourTime = true;
        AppleInterfaceStyle = "Dark";
        AppleTemperatureUnit = "Celsius";
        "com.apple.keyboard.fnState" = true;
      };
      finder = {
        NewWindowTarget = "Home";
        FXPreferredViewStyle = "Nlsv"; # List view
      };
      CustomUserPreferences."com.apple.dock".no-bouncing = true;
    };
  };

  flake.modules.homeManager.desktop = { lib, pkgs, ... }: {
    config = lib.mkMerge [
      {
        home.packages = [ pkgs.telegram-desktop ];

        programs.firefox.enable = true;

        home.persist.directories = [
          ".local/share/TelegramDesktop"
          ".local/state/wireplumber"
        ];
      }

      (lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
        gtk = {
          enable = true;
          theme = {
            name = "Adwaita-dark";
            package = pkgs.gnome-themes-extra;
          };
          iconTheme = {
            name = "Papirus-Dark";
            package = pkgs.papirus-icon-theme;
          };
        };

        qt = {
          enable = true;
          platformTheme.name = "gtk3";
        };

        home.pointerCursor = {
          enable = true;
          name = "Adwaita";
          package = pkgs.adwaita-icon-theme;
          size = 24;
        };
      })

      (lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        home.packages = with pkgs; [
          caffeine
          raycast
        ];
      })
    ];
  };
}
