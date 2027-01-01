{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/weather/
  programs.noctalia.settings.widget.weather = {
    max_length = 160;
    show_condition = true;
    show_temperature = true;
    glyph_position = "before";
    peek = false;
    peek_delay_ms = 100;
  };
}
