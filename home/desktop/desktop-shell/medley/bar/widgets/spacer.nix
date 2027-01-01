{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 隔板
  programs.waybar.settings.main."custom/separator" = {
    format = "|";
    tooltip = false;
  };
}
