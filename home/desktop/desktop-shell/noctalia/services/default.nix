{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./bluetooth.nix
    ./brightness.nix
    ./location.nix
    ./nightlight.nix
    ./idle.nix
    ./notification.nix
    ./sysmon.nix
    ./weather.nix
  ];
}
