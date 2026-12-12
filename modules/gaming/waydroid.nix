{
  flake.modules.nixos.gaming = {
    virtualisation.waydroid.enable = true;
    preservation.preserveAt."/persist".directories = [ "/var/lib/waydroid" ];
  };

  flake.modules.homeManager.gaming = {
    home.persist.directories = [ ".local/share/waydroid" ];
  };
}
