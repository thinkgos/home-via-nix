{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    #! 通用工具
    bottom # 图形化进程/系统监控器
    btop # 图形化进程/系统监控器
    navi # 交互式命令行工具提示
    ncdu # 磁盘分析工具
    oxker # docker查看和管理
    termscp # A feature rich terminal UI file transfer  https://github.com/veeso/termscp
  ];
}
