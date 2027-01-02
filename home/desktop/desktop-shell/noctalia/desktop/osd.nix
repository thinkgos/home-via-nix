{
  config,
  lib,
  pkgs,
  ...
}:
{
  # On-screen display
  # https://docs.noctalia.dev/noctalia/desktop/osd/
  programs.noctalia.settings.osd = {
    enabled = true;
    monitors = [ ];
    position = "top_center";
    position_vertical = "top_center";
    orientation = "horizontal";
    hide_delay_ms = 1200;
    scale = 1.25;
    background_opacity = 0.85;
    border = false;
    border_color = "outline_variant";
    border_width = 1;
    follow_focused_output = false;
    offset_x = 20;
    offset_y = 8;
    # 所有默认均为 true
    # kinds = {
    #   volume = true;
    #   volume_output = true;
    #   volume_input = true;
    #   brightness = true;
    #   wifi = true;
    #   bluetooth = true;
    #   power_profile = true;
    #   caffeine = true;
    #   nightlight = true;
    #   dnd = true;
    #   lock_keys = true;
    #   keyboard_layout = true;
    #   media = true;
    #   media_volume = true;
    #   privacy = true;
    #   keyboard_backlight = true;
    #   custom = true;
    # };
  };
}
