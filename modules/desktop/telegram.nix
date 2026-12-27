{
  flake.modules.homeManager.desktop =
    { pkgs, ... }:
    let
      telegram = pkgs.telegram-desktop;
      waylandFocusPatch = pkgs.fetchpatch {
        name = "telegram-wayland-media-viewer-focus.patch";
        url = "https://github.com/Arcohol/tdesktop/commit/bad6a889b2c55293d628f942c7a846eab51ac313.patch";
        hash = "sha256-QWIcIXGbQzn5KvygVcJ2iE8yHQpOmXf3r+Aq4K1R9nA=";
      };
      patchedTelegram = telegram.override {
        unwrapped = telegram.unwrapped.overrideAttrs (prev: {
          patches = prev.patches ++ [ waylandFocusPatch ];
        });
      };
    in
    {
      home.packages = [ (if pkgs.stdenv.hostPlatform.isLinux then patchedTelegram else telegram) ];
      home.persist.directories = [ ".local/share/TelegramDesktop" ];
    };
}
