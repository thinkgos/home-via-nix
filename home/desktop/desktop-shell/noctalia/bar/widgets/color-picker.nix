{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/color-picker/
  programs.noctalia.settings.widget.color_picker = {
    glyph = "color-picker";
    custom_image = "";
    custom_image_colorize = false;
  };
}
