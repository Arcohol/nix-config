{
  flake.modules.nixos."hosts/merlot" =
    { pkgs, ... }:
    let
      rgb = "${pkgs.openrgb}/bin/openrgb --nodetect --device X570-F --zone 1 --size 1 --zone 2 --size 1";
    in
    {
      services.hardware.openrgb.enable = true;
      systemd.services.openrgb.postStart = ''
        until ${rgb} --mode Static --color FF5000; do
          sleep 1
        done
      '';

      home-manager.users.arcohol.xdg.configFile."niri/lock".text = ''
        #!${pkgs.runtimeShell}
        ${pkgs.swaylock}/bin/swaylock --ready-fd 3 -i ~/Pictures/wallpaper.jpg 3> >(
          read -r && ${rgb} --mode Off
        ) && ${rgb} --mode Static --color FF5000
      '';
    };
}
