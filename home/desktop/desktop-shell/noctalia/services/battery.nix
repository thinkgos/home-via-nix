{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 亮度
  # https://docs.noctalia.dev/noctalia/services/battery/
  programs.noctalia.settings.battery = {
    warning_threshold = 20;
  };
}
