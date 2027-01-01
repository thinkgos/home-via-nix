{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 蓝牙
  # BUG: 耳机连接成功, 但鼠标连不上!!
  programs.waybar.settings.main.bluetooth = {
    format = " {status}";
    format-connected = " {device_alias}";
    format-connected-battery = " {device_alias} {device_battery_percentage}%";
    format-disabled = "󰂲 disabled";
    format-off = "󰂲 off";
    format-no-controller = "";
    tooltip-format = "{controller_alias}\t{controller_address}\n\n{num_connections} connected";
    tooltip-format-connected = "{controller_alias}\t{controller_address}\n\n{num_connections} connected\n\n{device_enumerate}";
    tooltip-format-enumerate-connected = "{device_alias}\t{device_address}";
    tooltip-format-enumerate-connected-battery = "{device_alias}\t{device_address}\t{device_battery_percentage}%";
    on-click = "${pkgs.blueman}/bin/blueman-manager";
  };
}
