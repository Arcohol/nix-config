{
  flake.modules.homeManager.niri = { pkgs, ... }: {
    services.mako = {
      enable = true;
      settings = {
        font = "monospace 16px";
        default-timeout = 5000;
        anchor = "top-right";
        "category=toast" = {
          anchor = "top-center";
          text-alignment = "center";
          on-notify = "none";
          default-timeout = 1000;
          history = false;
          format = "%s";
          background-color = "#1e1e2e";
          text-color = "#cdd6f4";
          border-color = "#cba6f7";
          progress-color = "#4b367c";
        };
        on-notify = "exec ${pkgs.pipewire}/bin/pw-play --volume=1.0 ${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/message.oga";
      };
    };
  };
}
