{
  flake.modules.homeManager.desktop =
    { pkgs, ... }:
    let
      telegram = pkgs.telegram-desktop;
      patchedTelegram = telegram.override {
        unwrapped = telegram.unwrapped.overrideAttrs (prev: {
          patches = prev.patches ++ [ ./telegram-wayland-tooltip-guard.patch ];
        });
      };
    in
    {
      home.packages = [ (if pkgs.stdenv.hostPlatform.isLinux then patchedTelegram else telegram) ];
      home.persist.directories = [ ".local/share/TelegramDesktop" ];
    };
}
