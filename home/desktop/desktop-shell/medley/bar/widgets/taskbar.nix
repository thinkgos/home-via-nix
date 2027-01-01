{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 任务栏
  programs.waybar.settings.main."wlr/taskbar" = {
    format = "{icon}";
    icon-theme = "Numix-Circle";
    tooltip = true;
    tooltip-format = "{title}";
    on-click = "activate";
  };
}
