{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 网络
  programs.waybar.settings.main.network = {
    interval = 10;
    format = "{ifname}";
    format-wifi = "{icon} 󰓅 {linkSpeed}";
    format-ethernet = "󰈁 󰓅 {linkSpeed}";

    # format = "{ifname}";
    # format-wifi = "{icon}";
    # format-ethernet = "󰈁";
    format-disconnected = "󰈂";
    format-linked = "󰈁 {ifname} (No IP)";
    tooltip = true;
    tooltip-format = "{ipaddr}  {bandwidthUpBytes}  {bandwidthDownBytes}";
    tooltip-format-wifi = "{essid} {icon} {signalStrength}%\n-----------------------\n\nIP: {ipaddr}\nGateway: {gwaddr}\nNetmask: {netmask}";
    tooltip-format-ethernet = "󰌘 {ifname}\n-----------------------\n\nIP: {ipaddr}\nGateway: {gwaddr}\nNetmask: {netmask}";
    tooltip-format-disconnected = "󰌙 Disconnected";
    max-length = 30;
    format-icons = [
      "󰤯"
      "󰤟"
      "󰤢"
      "󰤥"
      "󰤨"
    ];
    on-click = "${pkgs.networkmanagerapplet}/bin/nm-connection-editor";
  };
}
