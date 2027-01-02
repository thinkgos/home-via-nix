{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/clipboard/
  programs.noctalia.settings.widget.clipboard = {
    glyph = "clipboard";
    custom_image = "";
    custom_image_colorize = false;
  };
}
