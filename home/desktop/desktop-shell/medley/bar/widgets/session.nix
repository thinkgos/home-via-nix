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
    # on-click = "${pkgs.wleave}/bin/wleave";
    # on-click = "wlogout -b 2";
    tooltip = false;
  };
}
