{
  flake.modules.homeManager.niri = {
    programs.fuzzel = {
      enable = true;
      settings = {
        main = {
          icon-theme = "Papirus-Dark";
          line-height = 16;
          terminal = "foot";
          filter-desktop = true;
        };
        border.radius = 4;
        colors = {
          background = "fdf6e399";
          text = "0d141aff";
          input = "0d141aff";
          message = "0d141aff";
          prompt = "002d34ff";
          placeholder = "002d34ff";
          counter = "002d34ff";
          match = "002d34ff";
          selection = "103741ff";
          selection-text = "ffffffff";
          selection-match = "91f6e5ff";
        };
      };
    };
  };
}
