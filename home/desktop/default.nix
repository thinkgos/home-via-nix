{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./windows-manager
    ./desktop-shell
    ./apps
    ./gtk.nix
    ./qt.nix
    ./stylix.nix
    ./pointer-cursor.nix
    ./i18n.nix
  ];
}
