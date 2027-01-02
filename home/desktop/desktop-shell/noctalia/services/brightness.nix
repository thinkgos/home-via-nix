{
  config,
  lib,
  pkgs,
  ...
}:
{
  # 亮度
  # https://docs.noctalia.dev/noctalia/services/brightness/
  programs.noctalia.settings.brightness = {
    enable_ddcutil = false;
    ignore_mmids = [ ];
    minimum_brightness = 0.0;
    sync_all_monitors = false;
    enable_scheduled_brightness = false;
    scheduled_day_brightness = 1.0;
    scheduled_night_brightness = 0.5;
  };
}
