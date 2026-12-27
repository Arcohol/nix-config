{
  flake.modules.nixos.desktop = { lib, pkgs, ... }: {
    fonts = {
      packages = with pkgs; [
        noto-fonts
        sarasa-gothic
        inter
      ];
      fontconfig = {
        defaultFonts = {
          monospace = [ "Sarasa Mono Slab SC" ];
          sansSerif = [
            "Inter"
            "Noto Sans CJK SC"
          ];
          serif = [
            "Noto Serif"
            "Noto Serif CJK SC"
          ];
        };
        localConf =
          let
            sansSerifAliases = [
              "ui-sans-serif"
              "Arial"
              "PingFang SC"
              "Microsoft Sans Serif"
              "Helvetica"
            ];
            aliasRule = family: ''
              <match target="pattern">
                <test qual="any" name="family"><string>${family}</string></test>
                <edit name="family" mode="assign" binding="same"><string>sans-serif</string></edit>
              </match>
            '';
          in
          ''
            <fontconfig>
              ${lib.concatMapStringsSep "\n" aliasRule sansSerifAliases}
            </fontconfig>
          '';
      };
    };
  };

  flake.modules.darwin.desktop = { pkgs, ... }: {
    fonts.packages = with pkgs; [
      sarasa-gothic
      inter
    ];
  };
}
