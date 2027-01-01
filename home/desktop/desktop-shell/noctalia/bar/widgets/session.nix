{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/session/
  programs.noctalia.settings.widget.session = {
    glyph = "shutdown";
    custom_image = "";
    custom_image_colorize = false;
  };
}
