{
  flake.modules.nixos.system = {
    services.tailscale.enable = true;
    preservation.preserveAt."/persist".directories = [ "/var/lib/tailscale" ];
  };

  flake.modules.darwin.system = {
    services.tailscale.enable = true;
  };
}
