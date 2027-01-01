{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/lockscreen/
  programs.noctalia.settings.lockscreen = {
    enabled = false;
  };
}
