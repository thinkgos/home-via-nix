# 预设主机配置
#! NOTE: 对象会深度合并, 数组会被替换.

# theme/icon/cursor:
# ls $(nix build nixpkgs#[name] --no-link --print-out-paths)/share/[themes/icons/cursors]
{ lib, pkgs }:
{
  username = "";
  theme = {
    name = "WhiteSur-Dark";
    package = pkgs.whitesur-gtk-theme;
  };
  icon = {
    name = "WhiteSur-dark";
    package = pkgs.whitesur-icon-theme;
  };
  cursor = {
    name = "catppuccin-latte-mauve-cursors";
    package = pkgs.catppuccin-cursors.latteMauve;
  };
  # desktop = {
  #   window = "";
  #   window-version = "";
  #   monitor-primary = "";
  #   monitor-secondary = "";
  # };
  desktop = null;
  components = [
    # 键鼠共享
    # "deskflow"
    # "lan-mouse"
    # "lan-mouse-client"
  ];
  apps = [
    # "nushell"
    # "yt-dlp"
    # "wayvnc"
    # "sunshine"
    # "obs-studio"
    # 视频剪辑
    # "aegisub"
    # "subtitlecomposer"
    # "subtitleedit"
    # "ffsubsync"
    # "python313Packages.subliminal"
    # 长编译
    # "deepseek"
    # "opencode"
    # "chatgpt"
    # "sccache"
    # "kache"
    # "goup-rs"
  ];
  lang = [
    # "go"
    # "rust"
    # "python"
    # "cpp"
  ];
}
