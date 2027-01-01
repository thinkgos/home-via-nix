{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # 音频模拟器
  programs.waybar.settings.main =
    { }
    // lib.optionalAttrs (customize.desktop.window == "hyprland") {
      # 工作空间 ✅
      "hyprland/workspaces" = {
        format = "{icon}";
        format-icons = {
          "1" = "❶";
          "2" = "❷";
          "3" = "❸";
          "4" = "❹";
          "5" = "❺";
          "6" = "❻";
          "7" = "❼";
          "8" = "❽";
          "9" = "❾";
          # urgent = "◉";
          # active = "⊛";
          # visible = "";
          # default = "○";
          # empty = "○";
        };
        active-only = false;
        all-outputs = false;
        persistent-workspaces = {
          "*" = 2;
        };
        on-click = "activate";
        on-scroll-up = ''${pkgs.hyprland}/bin/hyprctl dispatch "hl.plugin.hyprsplit.dsp.focus({ workspace = 'r-1' })"'';
        on-scroll-down = ''${pkgs.hyprland}/bin/hyprctl dispatch "hl.plugin.hyprsplit.dsp.focus({ workspace = 'r+1' })"'';
      };
    }
    // lib.optionalAttrs (customize.desktop.window == "niri") {
      # 工作空间 ✅
      "niri/workspaces" = {
        format = "{icon}";
        format-icons = {
          "1" = "❶";
          "2" = "❷";
          "3" = "❸";
          "4" = "❹";
          "5" = "❺";
          "6" = "❻";
          "7" = "❼";
          "8" = "❽";
          "9" = "❾";
          # urgent = "◉";
          # active = "⊛";
          # visible = "";
          # default = "○";
          # empty = "○";
        };

        all-outputs = false;
        disable-click = false;
        disable-markup = false;
        current-only = false;
        hide-empty = false;
        on-click = "activate";
        on-scroll-up = "${pkgs.niri}/bin/niri msg action focus-workspace-up";
        on-scroll-down = "${pkgs.niri}/bin/niri msg action focus-workspace-down";
      };
    };
}
