{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 电量
  programs.waybar.settings.main.battery = {
    interval = 30;
    states = {
      good = 90;
      warning = 40;
      critical = 20;
    };
    format = "{icon} {capacity}%";
    # format-charging = " {capacity}%";
    # format-plugged = " {capacity}%";
    format-alt = "{icon} {capacity}% {time}";
    format-icons = {
      default = [
        "󰂎"
        "󰁺"
        "󰁻"
        "󰁼"
        "󰁽"
        "󰁾"
        "󰁿"
        "󰂀"
        "󰂁"
        "󰂂"
        "󰁹"
      ];
      charging = [
        "󰢟"
        "󰢜"
        "󰂆"
        "󰂇"
        "󰂈"
        "󰢝"
        "󰂉"
        "󰢞"
        "󰂊"
        "󰂋"
        "󰂅"
      ];
    };
    tooltip = true;
    tooltip-format = "{timeTo}";
  };
}
