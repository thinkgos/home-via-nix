{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./assist/assist.nix # 辅助
    ./bar # 状态栏
    ./services
    ./osd
    ./polkit # 身份验证
    ./lockscreen # 锁屏
    ./clipboard/clipboard.nix # 剪贴板
    ./file-manager/file-manager.nix # 文件管理器
    ./launcher/launcher.nix # 应用启动器
    ./session-menu # 会话目录
    ./wallpaper # 壁纸
  ];
}
