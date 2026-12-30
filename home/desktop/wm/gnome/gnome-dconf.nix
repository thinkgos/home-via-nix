{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  home.packages = with pkgs; [
    dconf2nix # 用于将dconf配置转换为nix表达式
  ];
  # dconf2nix: https://github.com/nix-community/dconf2nix
  # gvariant: https://github.com/nix-community/home-manager/blob/master/modules/lib/gvariant.nix
  dconf.settings = with lib.hm.gvariant; {
    # 查看相关配置: gsettings list-recursively org.gnome.xxx.xx
    # 导出路径具体的配置: dconf dump /org/xx/xx > xx.settings
    # 监听配置变化: dconf watch /org/xx/xx

    "org/gnome/desktop/privacy" = {
      remember-recent-files = true; # 文件历史记录
      recent-files-max-age = 30; # 文件历史持续时间
      remove-old-temp-files = true; # 自动清空临时文件
      remove-old-trash-files = true; # 自动清空回收站
      old-files-age = mkUint32 7; # 自动清空周期
    };
    "org/gnome/desktop/background" = {
      color-shading-type = "solid";
      picture-options = "zoom";
      picture-uri = "file:///${config.xdg.dataHome}/backgrounds/scenery/2.png";
      picture-uri-dark = "file:///${config.xdg.dataHome}/backgrounds/scenery/2.png";
      primary-color = "#000000000000";
      secondary-color = "#000000000000";
    };
    "org/gnome/desktop/screensaver" = {
      color-shading-type = "solid";
      lock-delay = mkUint32 300;
      lock-enabled = true;
      picture-options = "zoom";
      picture-uri = "file:///${config.xdg.dataHome}/backgrounds/scenery/1.png";
      primary-color = "#000000000000";
      secondary-color = "#000000000000";
    };
    "org/gnome/desktop/peripherals/mouse" = {
      speed = 0.325;
    };
    "org/gnome/mutter" = {
      dynamic-workspaces = false; # 动态工作空间 - 禁用
      workspaces-only-on-primary = true; # 工作空间只作用于主屏目
    };
    "org/gnome/mutter/keybindings" = {
      # toggle-tiled-left = mkEmptyArray type.string; # 分屏到左侧平铺窗口(tiling-shell覆盖)
      # toggle-tiled-right = mkEmptyArray type.string; # 分屏到右侧平铺窗口(tiling-shell覆盖)
      switch-monitor = [ "XF86Display" ];
    };
    # 主题
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      accent-color = "green";
      gtk-theme = customize.theme.name;
      cursor-theme = customize.cursor.name;
      icon-theme = customize.icon.name;
      font-name = "Inter 11";
      document-font-name = "Inter 11";
      monospace-font-name = "JetBrainsMono Nerd Font Mono 11";
    };
    "org/gnome/desktop/wm/keybindings" = {
      # unmaximize = mkEmptyArray type.string; # 取消最大化窗口(tiling-shell覆盖)
      # maximize = mkEmptyArray type.string; # 最大化窗口(tiling-shell覆盖)
      switch-applications = [ "<Alt>Tab" ];
      switch-applications-backward = mkEmptyArray type.string;

      switch-windows = [ "<Super>Tab" ];
      switch-windows-backward = [ "<Shift><Super>Tab" ];
      toggle-fullscreen = [ "<Super>f" ];
      toggle-maximized = [ "<Super>m" ];
      close = [ "<Super>q" ];

      move-to-monitor-down = mkEmptyArray type.string;
      move-to-monitor-left = mkEmptyArray type.string;
      move-to-monitor-right = mkEmptyArray type.string;
      move-to-monitor-up = mkEmptyArray type.string;

      switch-to-workspace-1 = [
        "<Super>1"
        "<Super>Home"
      ];
      switch-to-workspace-2 = [ "<Super>2" ];
      switch-to-workspace-3 = [ "<Super>3" ];
      switch-to-workspace-4 = [ "<Super>4" ];
      switch-to-workspace-last = [ "<Super>End" ];
      switch-to-workspace-left = [ "<Super>Page_Up" ];
      switch-to-workspace-right = [ "<Super>Page_Down" ];

      move-to-workspace-1 = [
        "<Shift><Super>1"
        "<Shift><Super>Home"
      ];
      move-to-workspace-2 = [ "<Shift><Super>2" ];
      move-to-workspace-3 = [ "<Shift><Super>3" ];
      move-to-workspace-4 = [ "<Shift><Super>4" ];
      move-to-workspace-last = [ "<Shift><Super>End" ];
      move-to-workspace-left = [ "<Shift><Super>Page_Up" ];
      move-to-workspace-right = [ "<Shift><Super>Page_Down" ];
    };
    "org/gnome/desktop/wm/preferences" = {
      num-workspaces = 4; # 工作空间数量
      button-layout = "close,minimize,maximize:appmenu"; # 窗口按钮布局
    };

    "org/gnome/settings-daemon/plugins/media-keys" = {
      terminal = mkEmptyArray type.string; # 禁用终端, 采用自定义快捷键
      www = [ "<Super>b" ]; # 启动浏览器
      calculator = [ "<Super>c" ]; # 启动计算器
      home = [ "<Super>e" ]; # 启动文件管理器

      screensaver = [ "<Super>l" ]; # 锁屏
      reboot = [ "<Alt><Super>m" ];
      # 自定义截图快捷键
      custom-keybindings = [
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3/"
      ];
    };
    # 自定义快捷键
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
      name = "terminal";
      command = "${pkgs.ghostty}/bin/ghostty";
      binding = "<Super>t";
    };
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1" = {
      name = "flameshot";
      command = "/bin/sh -c '${pkgs.flameshot}/bin/flameshot gui < /dev/null'";
      binding = "<Super>Print";
    };
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2" = {
      name = "albert";
      command = "${pkgs.albert}/bin/albert toggle";
      binding = "<Super>a";
    };
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3" = {
      name = "ide";
      command = "/bin/sh -c '${pkgs.vscode}/bin/code'";
      binding = "<Super>p";
    };
  };
}
