{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 锁屏
  # https://docs.noctalia.dev/noctalia/lockscreen/
  programs.noctalia.settings.lockscreen = {
    enabled = false;
  };
}
