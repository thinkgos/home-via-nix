{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 空闲抑制器
  programs.waybar.settings.main.idle_inhibitor = {
    format = "{icon}";
    format-icons = {
      activated = "󰅶"; # ☕️
      deactivated = "󰽥"; # 🫗
    };
  };
}
