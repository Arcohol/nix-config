{
  flake.modules.homeManager.development = { lib, pkgs, ... }: {
    programs.vscode = {
      enable = true;
      package = lib.mkIf pkgs.stdenv.hostPlatform.isLinux (
        pkgs.vscode.override { commandLineArgs = "--password-store=gnome-libsecret"; }
      );
    };

    home.persist.directories = [
      ".vscode"
      ".vscode-server"
      ".vscode-shared"
    ];
  };
}
