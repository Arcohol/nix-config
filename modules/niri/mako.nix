{
  flake.modules.homeManager.niri = { pkgs, ... }: {
    services.mako = {
      enable = true;
      settings = {
        font = "monospace 16px";
        default-timeout = 5000;
        on-notify = "exec ${pkgs.pipewire}/bin/pw-play --volume=1.0 ${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/message.oga";
      };
    };
  };
}
