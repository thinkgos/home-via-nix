{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.noctalia.settings.desktop_widgets.widget.calendar = {
    type = "calendar";
    # output = "";
    box_height = 320.0;
    box_width = 288.0;
    cx = 180.0;
    cy = 200.0;
    # placement_height = 1080.0;
    # placement_width = 1920.0;
    rotation = -0.0;
    settings = {
      background = true;
      background_opacity = 0.85;
      background_padding = 5;
      background_radius = 20;
      font_family = "JetBrainsMono Nerd Font Mono";
      show_events = false;
      show_events_location = false;
      show_week_numbers = false;
    };
  };
}
