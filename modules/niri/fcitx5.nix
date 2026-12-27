{
  flake.modules.nixos.niri = { pkgs, ... }: {
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        addons = with pkgs; [
          fcitx5-gtk
          (fcitx5-rime.override { rimeDataPkgs = [ rime-ice ]; })
          fcitx5-fluent
        ];
        waylandFrontend = true;
        settings = {
          globalOptions = {
            Behavior.ShareInputState = "All";
            Hotkey = {
              AltTriggerKeys = "";
              EnumerateForwardKeys = "";
              EnumerateBackwardKeys = "";
              EnumerateGroupForwardKeys = "";
              EnumerateGroupBackwardKeys = "";
              ActivateKeys = "";
              DeactivateKeys = "";
              PrevPage = "";
              NextPage = "";
              PrevCandidate = "";
              NextCandidate = "";
              TogglePreedit = "";
            };
            "Hotkey/TriggerKeys" = {
              "0" = "Control+space";
            };
          };
          addons = {
            classicui.globalSection = {
              Theme = "FluentDark-solid";
              Font = "Sans 12";
            };
          };
          inputMethod = {
            "Groups/0" = {
              Name = "Default";
              "Default Layout" = "us";
              DefaultIM = "keyboard-us";
            };
            "Groups/0/Items/0".Name = "keyboard-us";
            "Groups/0/Items/1".Name = "rime";
          };
        };
      };
    };
  };

  flake.modules.homeManager.niri = { pkgs, ... }: {
    xdg.dataFile = {
      # Fuzzel skips the Devices category used by Fcitx5’s Keyboard Layout Viewer.
      "icons/input-keyboard.svg".source =
        "${pkgs.papirus-icon-theme}/share/icons/Papirus-Dark/32x32/devices/input-keyboard.svg";
      "fcitx5/rime/default.custom.yaml" = {
        text = ''
          patch:
            __include: rime_ice_suggestion:/
        '';
      };
      "fcitx5/rime/rime_ice.custom.yaml" = {
        text = ''
          patch:
            "switches/@3/reset": 0
        '';
      };
    };
    home.persist.directories = [ ".local/share/fcitx5" ];
  };
}
