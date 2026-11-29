{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    boring # ssh tunnel manager https://github.com/alebeck/boring
    termscp # A feature rich terminal UI file transfer  https://github.com/veeso/termscp
  ];
}
