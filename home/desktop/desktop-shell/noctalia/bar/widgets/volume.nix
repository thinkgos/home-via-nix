{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/volume/
  programs.noctalia.settings.widget.volume = {
    device = "output";
    show_glyph = true;
    glyph = "";
    mute_glyph = "";
    effects_profile_glyphs = {
      Gaming = "device-gamepad";
      Music = "music";
    };
    custom_image = "";
    custom_image_colorize = false;
    show_label = true;
    hide_label_when_muted = false;
    glyph_position = "before";
    peek = false;
    peek_delay_ms = 100;
    mute_color = "error";
    hide_when_inactive = false;
  };
}
