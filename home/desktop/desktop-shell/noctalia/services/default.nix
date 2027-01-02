{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./bluetooth.nix
    ./location
    ./notification.nix
  ];
}
