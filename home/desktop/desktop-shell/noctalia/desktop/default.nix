{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  imports = [
    ./clipboard.nix
    ./osd.nix
    ./screenshot.nix
    ./hot-corners.nix
    ./session-menu.nix
    ./wallpaper.nix
    ./window-switcher.nix
  ];
}
