{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 显示器背光
  programs.waybar.settings.main.backlight = {
    # device = "intel_backlight";
    format = "{icon} {percent}% ";
    format-icons = [
      "🌑"
      "🌒"
      "🌓"
      "🌔"
      "🌕"
    ];
    # format-icons = [
    #   "󱩎 "
    #   "󱩏 "
    #   "󱩑 "
    #   "󱩒 "
    #   "󱩓 "
    #   "󱩔 "
    #   "󱩖 "
    # ];
    scroll-step = 1.0;
  };
}
