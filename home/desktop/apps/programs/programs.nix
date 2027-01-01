{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  imports = [
    ./share-desktop.nix
    ./share-input.nix
    ./cava/cava.nix
    ./video-clip.nix
  ]
  ++ lib.optional (builtins.elem "obs-studio" customize.apps) ./obs-studio.nix
  ++ lib.optional (builtins.elem "yt-dlp" customize.lang) ./yt-dlp.nix;

  home.packages = with pkgs; [
    zenity # 用于命令行或脚本弹出对话框
    slurp # wayland区域选择
    wl-clipboard # wayland剪贴板工具
    mission-center # 监控您的CPU,内存,磁盘,网络和GPU使用情况
    vlc # 多媒体播放器
    mpv # 多媒体播放器
    baobab # 磁盘占用分析工具
    gnome-disk-utility # 磁盘管理工具
    disktree # 用于查找和删除文件的磁盘使用情况树状图
    qalculate-gtk # 计算器
    inkscape # 矢量图形编辑工具
    kdePackages.okular # 文档查看器
    kdePackages.kdenlive # 视频编辑器
    kdePackages.gwenview # image viewer
    kdePackages.kcolorchooser # 颜色选择器
    kdePackages.ark # 压缩工具
    kdePackages.elisa # 音乐播放器
    kdePackages.sweeper # 磁盘清理工具
    digikam # 图片管理
    localsend # 局域网文件传输工具
    drawy # 画布工具
    cage # wayland的kiosk
    wooz # 缩放/放大镜工具
    freerdp # rdp远程桌面
  ];
}
