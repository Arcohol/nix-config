{
  flake.modules.homeManager.desktop = { pkgs, ... }: {
    home.packages = with pkgs; [
      qbittorrent
      spotify
    ];
    home.persist.directories = [
      ".local/state/mpv"
      ".local/share/qBittorrent"
    ];

    programs.mpv = {
      enable = true;
      config = {
        profile = "high-quality";
        sub-auto = "fuzzy";
        audio-file-auto = "fuzzy";
        save-position-on-quit = true;
        vo = "gpu-next";
        hwdec = "auto";
        autocreate-playlist = "filter";
        directory-filter-types = "video,audio";
      };
    };
  };
}
