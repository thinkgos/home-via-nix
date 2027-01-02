{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.noctalia.settings.desktop_widgets.widget.weather = {
    type = "weather";
    # output = "";
    box_height = 320.0;
    box_width = 288.0;
    cx = 180.0;
    cy = 560.0;
    # placement_height = 1080.0;
    # placement_width = 1920.0;
    rotation = 0.0;
    settings = {
      background_opacity = 0.85;
      background_padding = 5;
      background_radius = 25;
      color = "on_surface";
      font_family = "JetBrainsMono Nerd Font Mono";
      show_forecast = true;
      forecast_days = 5;
      shadow = true;
    };
  };
}
