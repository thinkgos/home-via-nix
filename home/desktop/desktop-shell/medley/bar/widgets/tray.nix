{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 托盘
  programs.waybar.settings.main.tray = {
    spacing = 8;
  };
}
