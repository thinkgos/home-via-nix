{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 夜间模式
  # https://docs.noctalia.dev/noctalia/services/night-light/
  programs.noctalia.settings.nightlight = {
    enabled = true;
    force = false;
    temperature_day = 6500;
    temperature_night = 4000;
  };
}
