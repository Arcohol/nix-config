{
  flake.modules.nixos.system = {
    networking.networkmanager.enable = true;
    networking.networkmanager.dns = "systemd-resolved";
    networking.nftables.enable = true;
    services.resolved.enable = true;

    preservation.preserveAt."/persist".directories = [
      "/var/lib/NetworkManager"
      "/etc/NetworkManager/system-connections"
    ];
  };
}
