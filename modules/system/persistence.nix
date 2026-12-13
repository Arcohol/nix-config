{
  flake.modules.nixos.system = { config, inputs, ... }: {
    imports = [ inputs.preservation.nixosModules.preservation ];
    preservation = {
      enable = true;
      preserveAt."/persist" = {
        commonMountOptions = [ "x-gvfs-hide" ];

        directories = [
          {
            directory = "/var/lib/nixos";
            inInitrd = true;
          }
          "/var/cache"
          "/var/log"
          "/var/lib/systemd"
        ];

        files = [
          {
            file = "/etc/machine-id";
            inInitrd = true;
          }
        ];

        users = builtins.mapAttrs (_: user: user.home.persist) config.home-manager.users // {
          root.directories = [ ".cache/nix" ];
        };
      };
    };

    systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ];
  };

  flake.modules.homeManager.system = { lib, ... }: {
    options.home.persist = {
      directories = lib.mkOption {
        default = [ ];
        type =
          with lib.types;
          listOf (
            either str (submodule {
              options = {
                directory = lib.mkOption { type = str; };
                mode = lib.mkOption { type = str; };
              };
            })
          );
        description = "Home directories to persist, optionally with an explicit mode.";
      };

      files = lib.mkOption {
        default = [ ];
        type = lib.types.listOf lib.types.str;
        description = "A list of files to persist.";
      };
    };

    config.home.persist.directories = [
      ".config"
      ".cache"
      {
        directory = ".local/share/keyrings";
        mode = "0700";
      }
      {
        directory = ".ssh";
        mode = "0700";
      }
      "Desktop"
      "Downloads"
      "Documents"
      "Music"
      "Pictures"
      "Projects"
      "Videos"
    ];
  };
}
