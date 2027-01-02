{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./swayosd/swayosd.nix
  ];
}
