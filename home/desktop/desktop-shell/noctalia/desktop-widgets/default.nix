{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./calendar.nix
    ./weather.nix
  ];
}
