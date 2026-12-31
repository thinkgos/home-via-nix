{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
let
  wmpkgs = pkgs.callPackage ./packages { inherit customize; };
in
{
  imports = [
    # hyprland, niri
    ./${customize.desktop.window}
    ./desktop-shell
  ];

  home.packages =
    with pkgs;
    [
      wlrctl # wayland扩展命令行工具
      wlopm # wayland电源管理工具

      hvn
    ]
    ++ (with wmpkgs; [
      wl-active-window
    ]);
}
