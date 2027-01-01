{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 色温管理
  imports = [
    ./wlsunset.nix
  ];
}
