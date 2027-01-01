{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.niri.settings.binds = {
    "Mod+T" = {
      action.spawn = [
        "sh"
        "-c"
        ''
          exec $(${pkgs.coreutils}/bin/shuf -n1 -e \
            "${pkgs.alacritty}/bin/alacritty" \
            "${pkgs.kitty}/bin/kitty" \
            "${pkgs.ghostty}/bin/ghostty" \
            "${pkgs.wezterm}/bin/wezterm" \
          )
        ''
      ];
      repeat = false;
      hotkey-overlay.title = "启动终端(随机一个)";
    };
    "Mod+Grave" = {
      action.spawn = [
        "${pkgs.piri}/bin/piri"
        "scratchpads"
        "dropdown-terminal"
        "toggle"
      ];
      repeat = false;
      hotkey-overlay.title = "启动下拉终端";
    };
    "Mod+N" = {
      action.spawn = [
        "${pkgs.alacritty}/bin/alacritty"
        "--class"
        "floating-terminal"
        "--title"
        "floating-terminal"
      ];
      repeat = false;
      hotkey-overlay.title = "启动浮动终端";
    };
    "Mod+Alt+N" = {
      action.spawn = [ "${pkgs.warp-terminal}/bin/warp-terminal" ];
      repeat = false;
      hotkey-overlay.title = "启动wrap终端";
    };
    "Mod+E" = {
      action.spawn = [ "${pkgs.nemo}/bin/nemo" ];
      repeat = false;
      hotkey-overlay.title = "启动文件管理器";
    };
    "Mod+B" = {
      action.spawn = [ "${pkgs.google-chrome}/bin/google-chrome-stable" ];
      repeat = false;
      hotkey-overlay.title = "启动浏览器";
    };
    "Mod+P" = {
      action.spawn = [ "${pkgs.vscode}/bin/code" ];
      repeat = false;
      hotkey-overlay.title = "启动code";
    };
    "Mod+Alt+P" = {
      action.spawn = [ "${pkgs.zed-editor}/bin/zeditor" ];
      repeat = false;
      hotkey-overlay.title = "启动zed";
    };
    "Mod+A" = {
      action.spawn = [
        "sh"
        "-c"
        "${pkgs.anyrun}/bin/anyrun close || ${pkgs.anyrun}/bin/anyrun"
      ];
      repeat = false;
      hotkey-overlay.title = "启动应用启动器";
    };
    "Mod+D" = {
      action.spawn = [
        "${pkgs.vicinae}/bin/vicinae"
        "toggle"
      ];
      repeat = false;
      hotkey-overlay.title = "启动多功能启动器";
    };
    "Mod+Space" = {
      action.spawn = [
        "hexecute"
      ];
      repeat = false;
      hotkey-overlay.title = "启动施法器";
    };
    "Mod+F1" = {
      action.spawn = [ "${pkgs.nirimod}/bin/nirimod" ];
      repeat = false;
      hotkey-overlay.title = "启动配置视图";
    };
    "Mod+Alt+Slash" = {
      action.show-hotkey-overlay = { };
      repeat = false;
      hotkey-overlay.title = "启动Hotkey";
    };
  };
}
