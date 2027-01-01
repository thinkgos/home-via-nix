{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  programs.waybar.settings.main =
    { }
    // lib.optionalAttrs (customize.desktop.window == "niri") {
      # 窗口 ✅
      "niri/window" = {
        format = "💥 {}";
        max-length = 30;
        separate-outputs = true;
        rewrite = {
          "💥 (.*) - Google Chrome" = " $1";
          "💥 (.*) - Visual Studio Code" = " $1";
          "💥 (.*) - vim" = " $1";
          "💥 (.*) - Kitty" = " $1";
          "💥 (.*) - Ghostty" = " $1";
          "💥 (.*) - Alacritty" = " $1";
          "💥 (.*) - zsh" = "󰆍 $1";
        };
        on-click = "${pkgs.niri}/bin/niri msg action maximize-column";
        # on-click-right = "${pkgs.niri}/bin/niri msg action ";
      };
    }
    // lib.optionalAttrs (customize.desktop.window == "hyprland") {
      # 当前工作空间窗口数 ✅
      "hyprland/windowcount" = {
        format = "󱂬 {}";
        format-empty = "󱂬 x";
        # format-windowed = "[T]";
        # format-fullscreen= "[{}]";
        separate-outputs = true;
      };
      # 窗口 ✅
      "hyprland/window" = {
        format = "💥 {}";
        max-length = 30;
        separate-outputs = true;
        rewrite = {
          "💥 (.*) - Google Chrome" = " $1";
          "💥 (.*) - Visual Studio Code" = " $1";
          "💥 (.*) - vim" = " $1";
          "💥 (.*) - Kitty" = " $1";
          "💥 (.*) - Ghostty" = " $1";
          "💥 (.*) - Alacritty" = " $1";
          "💥 (.*) - zsh" = "󰆍 $1";
        };
        on-click = ''${pkgs.hyprland}/bin/hyprctl dispatch "hl.dsp.window.fullscreen({ mode = 'maximized', action = 'toggle' })"'';
        on-click-right = ''${pkgs.hyprland}/bin/hyprctl dispatch "hl.dsp.layout('togglesplit')"''; # Dwindle切换横纵分割
      };
    };
}
