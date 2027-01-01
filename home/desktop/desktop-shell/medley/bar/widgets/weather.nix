{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 天气
  programs.waybar.settings.main."custom/weather" = {
    interval = 3600;
    exec = "${pkgs.wttrbar}/bin/wttrbar --lang=zh --location Fuzhou";
    format = "{} ";
    return-type = "json";
    on-click = "${pkgs.google-chrome}/bin/google-chrome-stable https://wttr.in";
  };
}
