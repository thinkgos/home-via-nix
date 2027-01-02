{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 天气
  # https://docs.noctalia.dev/noctalia/services/weather/
  programs.noctalia.settings.weather = {
    enabled = true;
    refresh_minutes = 30;
    unit = "metric";
    effects = true;
  };
}
