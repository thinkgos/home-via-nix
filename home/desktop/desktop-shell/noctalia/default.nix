{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  imports = [
    ./bar
    ./desktop-widgets
    ./services
    ./clipboard.nix
    ./theme.nix
    ./lockscreen.nix
    ./osd.nix
    ./screenshot.nix
    ./dock.nix
    ./hot-corners.nix
    ./session-menu.nix
    ./wallpaper.nix
    ./window-switcher.nix
  ];

  # https://github.com/noctalia-dev/noctalia
  # https://docs.noctalia.dev/noctalia/
  # https://nix-community.github.io/home-manager/options/home-manager/programs/noctalia.html
  programs.noctalia = {
    enable = true;
    systemd.enable = false;
    checkConfig = true;
    customPalettes = { };
    # https://docs.noctalia.dev/noctalia/configuration/
    settings = {
    };
  };
}
