{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./widgets/active-window.nix
    ./widgets/audio-visualizer.nix
    ./widgets/battery.nix
    ./widgets/bluetooth.nix
    ./widgets/brightness.nix
    ./widgets/clipboard.nix
    ./widgets/clock.nix
    ./widgets/color-picker.nix
    ./widgets/media.nix
    ./widgets/network.nix
    ./widgets/notifications.nix
    ./widgets/privacy.nix
    ./widgets/screenshot.nix
    ./widgets/session.nix
    ./widgets/spacer.nix
    ./widgets/sysmon.nix
    ./widgets/taskbar.nix
    ./widgets/tray.nix
    ./widgets/volume.nix
    ./widgets/wallpaper.nix
    ./widgets/weather.nix
    ./widgets/workspaces.nix
  ];

  # https://docs.noctalia.dev/noctalia/dock/
  programs.noctalia.settings.bar = {
    order = [ "main" ];
    main = {
      # 位置和行为
      enabled = true;
      position = "top";
      layer = "auto";
      auto_hide = true;
      auto_hide_delay_ms = 600;
      smart_auto_hide = true;
      show_on_workspace_switch = true;
      reserve_space = false;
      auto_hide_reserve_space = false;
      margin_ends = 0;
      margin_edge = 0;
      margin_opposite_edge = 0;
      padding = 8;
      widget_spacing = 8;
      start = [
        "workspaces"
        "weather"
        "cpu"
        "ram"
        "disk"
        "disk-ext"
        "cpu-temp"
        "taskbar"
        "active_window"
      ];
      center = [
        "clock"
        "notifications"
        "audio_visualizer"
        "media"
      ];
      end = [
        "caffeine"
        "spacer"
        "clipboard"
        "screenshot"
        "wallpaper"
        "color_picker"
        "spacer"
        "tray"
        "spacer"
        "network"
        "bluetooth"
        "volume"
        "battery"
        "brightness"
        "privacy"
        "session"
      ];
      # 外观
      thickness = 28;
      background_opacity = 0.88;
      compositor_blur = true;
      border = "outline_variant";
      border_width = 0.0;
      shadow = true;
      contact_shadow = false;
      panel_overlap = 1;
      radius = 12;
      radius_top_left = 0;
      radius_top_right = 0;
      radius_bottom_left = 0;
      radius_bottom_right = 0;
      concave_edge_corners = false;

      capsule = false;
      capsule_thickness = 0.76;
      capsule_fill = "surface_container";
      capsule_radius = 8.0;
      capsule_opacity = 1.0;
      capsule_padding = 6;
      capsule_border = "outline_variant";
      capsule_border_width = 1.0;
      hover_highlight = true;
      show_tooltip = true;

      # 文字和缩放
      scale = 1.0;
      font_scale = 1.0;
      font_weight = 500;
      font_family = "JetBrainsMono Nerd Font Mono";
    };
  };
}
