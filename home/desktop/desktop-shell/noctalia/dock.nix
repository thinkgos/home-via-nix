{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/dock/
  programs.noctalia.settings.dock = {
    enabled = true;
    pinned = [
      "com.google.Chrome"
      "dev.zed.Zed"
      "code"
    ];
    position = "bottom";
    layer = "top";
    active_monitor_only = false;
    show_running = true;
    margin_ends = 0;
    margin_edge = 5;
    auto_hide = true;
    smart_auto_hide = true;
    reserve_space = false;
    auto_hide_reveal_delay_ms = 250;
    # 外观
    icon_size = 36;
    main_axis_padding = 16;
    cross_axis_padding = 8;
    item_spacing = 6;
    background_opacity = 0.88;
    compositor_blur = true;

    border = "outline_variant";
    border_width = 0.0;
    shadow = true;
    icon_shadow = true;

    radius = 16;
    radius_top_left = 16;
    radius_top_right = 16;
    radius_bottom_left = 16;
    radius_bottom_right = 16;
    concave_edge_corners = false;
    colorize_icons = false;

    active_scale = 1.0;
    inactive_scale = 0.85;
    active_opacity = 1.0;
    inactive_opacity = 0.85;
    magnification = true;
    magnification_scale = 1.8;
    icon_saturation = 1.0;
    show_instance_count = true;
    show_dots = true;

    launcher_position = "none";
    launcher_icon = "grid-dots";
    launcher_custom_image = "";
    launcher_custom_image_colorize = false;

  };
}
