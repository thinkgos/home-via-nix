{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 会话目录
  imports = [
    ./wlogout/wlogout.nix
    ./wleave/wleave.nix
  ];
}
