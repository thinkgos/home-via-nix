{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  imports = [
    ./calendar.nix
    ./weather.nix
  ];
}
