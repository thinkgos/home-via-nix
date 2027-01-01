{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  imports = [
    ./widgets/active-window.nix
    ./widgets/audio-visualizer.nix
    ./widgets/battery.nix
    ./widgets/bluetooth.nix
    ./widgets/brightness.nix
    ./widgets/caffeine.nix
    ./widgets/clock.nix
    ./widgets/network.nix
    ./widgets/notifications.nix
    ./widgets/privacy.nix
    ./widgets/session.nix
    ./widgets/spacer.nix
    ./widgets/sysmon.nix
    ./widgets/taskbar.nix
    ./widgets/tray.nix
    ./widgets/volume.nix
    ./widgets/weather.nix
    ./widgets/workspaces.nix
  ];

  # 状态栏
  # https://github.com/Alexays/Waybar/wiki
  # https://github.com/Alexays/Waybar/wiki/Configuration
  programs.waybar = {
    enable = true;
    systemd = {
      enable = true;
    };
    settings = {
      main = {
        layer = "top";
        exclusive = true;
        passthrough = true;
        position = "top";
        mode = "dock";
        height = 28;
        spacing = 5;
        # margin = "0";

        modules-left =
          if customize.desktop.window == "hyprland" then
            [
              "hyprland/windowcount"
              "hyprland/workspaces"
              "custom/weather"
              "group/monitor#drawer"
              "wlr/taskbar"
              "hyprland/window"
            ]
          else if customize.desktop.window == "niri" then
            [
              "niri/workspaces"
              "custom/weather"
              "group/monitor#drawer"
              "wlr/taskbar"
              "niri/window"
            ]
          else
            [ ];
        modules-center = [
          "clock"
          "custom/notification"
          "cava"
        ];
        modules-right = [
          "idle_inhibitor"
          "custom/screen#toolbox"
          "custom/separator"
          "tray"
          "custom/separator"
          "network"
          "bluetooth"
          "pulseaudio"
          # "pulseaudio/slider"
          "battery"
          "backlight"
          "privacy"
          "custom/power"
        ];

        "custom/screen#toolbox" = {
          format = "🎯";
          tooltip = false;
          menu = "on-click";
          menu-file = "${config.xdg.configHome}/waybar/popup/screenshot-toolbox.xml";
          menu-actions = {
            "screen-color-picker" = "/bin/pkill -SIGUSR1 ie-r";
            "screen-color-history" = "/bin/pkill -SIGUSR2 ie-r";
            "screen-color-chooser" =
              "/bin/pkill kcolorchooser || ${pkgs.kdePackages.kcolorchooser}/bin/kcolorchooser";
            "screen-recorder" = "/bin/systemd-run --user /bin/flatpak run io.github.seadve.Kooha";
            "ocr" = "${pkgs.hvn}/bin/hvn-screen -m ocr";
            "screen-pixel-measure" = "${pkgs.hvn}/bin/hvn-screen -m pixel-measure";
            "screenshot-window" = "${pkgs.hvn}/bin/hvn-screen -m window";
            "screenshot-fullscreen" = "${pkgs.hvn}/bin/hvn-screen -m fullscreen";
            "screenshot-region" = "${pkgs.hvn}/bin/hvn-screen -m region";
            "screenshot-window-annotate" = "${pkgs.hvn}/bin/hvn-screen -m window-annotate";
            "screenshot-fullscreen-annotate" = "${pkgs.hvn}/bin/hvn-screen -m fullscreen-annotate";
            "screenshot-region-annotate" = "${pkgs.hvn}/bin/hvn-screen -m region-annotate";
          };
        };
      };
    };
    style = builtins.readFile ./style.gtk.css;
    # style = null;
  };
  # create the config file for the toolbox menu
  xdg.configFile = {
    "waybar/popup" = {
      source = ./popup;
      recursive = true;
    };
  };
}
