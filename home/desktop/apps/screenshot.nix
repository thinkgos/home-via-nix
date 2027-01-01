{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 截图标注
  home.packages = with pkgs; [
    grim # 截图工具
  ];
  # https://github.com/Satty-org/Satty
  programs.satty = {
    enable = true;
    # https://satty-org.github.io/Satty/usage/config/
    settings = {
      general = {
        # Change to true to automatically copy to clipboard after every annotation change (0.21.0)
        auto-copy = false;
        # Configure the command to be called on copy, for example `wl-copy`
        copy-command = "wl-copy";
        # After copying the screenshot, save it to a file as well
        save-after-copy = false;

        # Select the tool on startup [possible values: see `satty --help`]
        initial-tool = "rectangle";
        # Change to true to automatically select newly created annotation (0.23.0)
        # auto-select-new = false;
        # Aspect ratios used when holding Shift while drawing - also matches inverse aspect ratios
        # aspect-ratios = [[1  1] [1 2] [5 4] [4 3] [7 5] [3 2] [16 9]];
        # Scale the sizes of the tools using line widths or font sizes (pen, brush, highlighter,
        # line, arrow, rectangle, ellipse, text, marker), applied once at startup (changed in 0.23.0)
        annotation-size-factor = 0.5;
        # experimental feature: adjust history size for brush input smoothing (0: disabled, default: 0, try e.g. 5 or 10)
        brush-smooth-history-size = 10;

        # Actions to trigger on right click (order is important)
        # [possible values: save-to-clipboard, save-to-file, save-to-file-as, copy-filepath-to-clipboard, exit]
        actions-on-right-click = [ ];
        # Actions to trigger on Enter key (order is important)
        # [possible values: save-to-clipboard, save-to-file, save-to-file-as, copy-filepath-to-clipboard, exit]
        actions-on-enter = [
          "save-to-clipboard"
          "save-to-file"
          "exit"
        ];
        # Actions to trigger on Escape key (order is important)
        # [possible values: save-to-clipboard, save-to-file, save-to-file-as, copy-filepath-to-clipboard, exit]
        actions-on-escape = [ "exit" ];
        # Action to perform when the Enter key is pressed [possible values: see `satty --help`]
        # Deprecated since 0.19.0: use actions-on-enter instead
        action-on-enter = "save-to-clipboard";
        # Right click to copy
        # Deprecated since 0.19.0: use actions-on-right-click instead
        right-click-copy = false;
      };
      # Styles of the tools (0.23.0)
      # corner-roundness (now corner-radius), default-fill-shapes and default-round-caps
      # from [general] were replaced by this section.
      # The shared style, used for all values not set for a tool
      # style = {
      #   color = 2;
      #   size = 3;
      #   small = 3;
      #   medium = 5;
      #   large = 7;
      #   # Fill shapes
      #   fill = false;
      #   # Round caps for lines and arrows, round corners for rectangles
      #   round-caps = true;
      #   # Radius of rounded corners in pixels, used with round-caps (0 disables rounded corners)
      #   corner-radius = 12;
      #   # Opacity in percent, multiplied with the alpha of the color
      #   opacity = 90;
      # };
    };
  };

  # https://github.com/niri-wm/niri/issues/117
  # https://github.com/flameshot-org/flameshot/issues/3605
  services.flameshot = {
    enable = customize.desktop.window == "hyprland"; # BUG: 暂不支持niri
    # https://github.com/flameshot-org/flameshot/blob/master/flameshot.example.ini
    settings = {
      General = {
        showStartupLaunchMessage = false;
        disabledTrayIcon = false;
        autoCloseIdleDaemon = true;
        contrastOpacity = 188;
        savePath = "${config.home.homeDirectory}/Pictures/screenshots";
        saveAsFileExtension = ".png";
        filenamePattern = "%Y%m%d%H%M%S";
      };
    };
  };
}
