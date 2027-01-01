{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 锁屏
  imports = [
    ./swaylock.nix
  ];
}
