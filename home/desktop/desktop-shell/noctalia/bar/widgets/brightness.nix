{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/brightness/
  programs.noctalia.settings.widget.brightness = {
    show_label = true;
    show_glyph = true;
    glyph_position = "before";
    peek = false;
    peek_delay_ms = 100;
    show_when_unavailable = true;
  };
}
