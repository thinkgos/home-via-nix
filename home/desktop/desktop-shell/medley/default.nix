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
    ./desktop # 桌面
    ./services # 服务
    ./polkit # 身份验证
    ./lockscreen # 锁屏
    ./file-manager/file-manager.nix # 文件管理器
    ./launcher/launcher.nix # 应用启动器
  ];
}
