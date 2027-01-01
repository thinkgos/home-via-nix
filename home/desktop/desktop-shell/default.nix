{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  imports = [
    ./noctalia # noctalia
    ./medley # medley 集成
  ];
  home.packages = with pkgs; [
    blueman # 蓝牙管理器
    pavucontrol # 音量控制工具
    networkmanagerapplet # NetworkManager控制中心
  ];
}
