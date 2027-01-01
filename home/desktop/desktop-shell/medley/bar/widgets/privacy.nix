{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 隐私
  programs.waybar.settings.main.privacy = {
    modules = [
      {
        type = "screenshare";
        tooltip = true;
        tooltip-icon-size = 24;
      }
      {
        type = "audio-out";
        tooltip = true;
        tooltip-icon-size = 24;
      }
      {
        type = "audio-in";
        tooltip = true;
        tooltip-icon-size = 24;
      }
    ];
    ignore-monitor = true;
    ignore = [
      {
        type = "audio-in";
        name = "cava";
      }
      {
        type = "screenshare";
        name = "obs";
      }
    ];
  };
}
