{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./osd
    ./clipboard # 剪贴板
    ./session-menu # 会话目录
    ./wallpaper # 壁纸
  ];
}
