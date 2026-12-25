{
  config,
  lib,
  pkgs,
  ...
}:
{

  imports = [
    ./assets.nix
    ./autostart.nix
    ./desktop-entries.nix
  ];
  xdg = {
    enable = true;
    mime.enable = true;
    # add to XDG_DATA_DIRS
    systemDirs.data = [
      "/var/lib/flatpak/exports/share"
      "$HOME/.local/share/flatpak/exports/share"
    ];
    userDirs = {
      enable = true;
      createDirectories = true;
      setSessionVariables = false;
      desktop = "${config.home.homeDirectory}/Desktop";
      documents = "${config.home.homeDirectory}/Documents";
      download = "${config.home.homeDirectory}/Downloads";
      music = "${config.home.homeDirectory}/Music";
      pictures = "${config.home.homeDirectory}/Pictures";
      projects = "${config.home.homeDirectory}/Projects";
      publicShare = "${config.home.homeDirectory}/Public";
      templates = "${config.home.homeDirectory}/Templates";
      videos = "${config.home.homeDirectory}/Videos";
      extraConfig = {
        program = "${config.home.homeDirectory}/Programs";
        tmp = "${config.home.homeDirectory}/Tmp";
        screenshots = "${config.home.homeDirectory}/Pictures/screenshots";
      };
    };
  };
}
