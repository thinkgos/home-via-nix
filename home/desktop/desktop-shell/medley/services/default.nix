{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./idle # 空闲管理
    ./sunset # 色温管理
    ./notifications # 通知服务
    ./bluetooth.nix # 蓝牙服务
  ];
}
