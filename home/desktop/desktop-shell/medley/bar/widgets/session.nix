{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 电源
  programs.waybar.settings.main."custom/power" = {
    format = "⏻";
    on-click = "${pkgs.wlogout}/bin/wlogout -b 3";
    tooltip = false;
  };
}
