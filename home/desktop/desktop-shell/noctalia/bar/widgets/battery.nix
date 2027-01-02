{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/battery/
  programs.noctalia.settings.widget.battery = {
    type = "battery";
    device = "auto";
    display_mode = "graphic";
    show_label = true;
    label_content = "percent";
    glyph_position = "before";
    peek = false;
    peek_delay_ms = 100;
    hide_when_plugged = false;
    hide_when_full = false;
    warning_color = "error";
  };
}
