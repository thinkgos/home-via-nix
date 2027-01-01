{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 通知
  programs.waybar.settings.main."custom/notification" = {
    tooltip = true;
    format = "<span size='13pt'>{icon}</span>";
    format-icons = {
      notification = "󱅫";
      none = "󰂜";
      dnd-notification = "󰂠";
      dnd-none = "󰪓";
      inhibited-notification = "󰂛";
      inhibited-none = "󰪑";
      dnd-inhibited-notification = "󰂛";
      dnd-inhibited-none = "󰪑";
    };
    return-type = "json";
    exec-if = "${pkgs.which}/bin/which swaync-client";
    exec = "${pkgs.swaynotificationcenter}/bin/swaync-client -swb";
    on-click = "${pkgs.swaynotificationcenter}/bin/swaync-client -t -sw";
    on-click-right = "${pkgs.swaynotificationcenter}/bin/swaync-client -d -sw";
    escape = true;
  };
}
