{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/wallpaper/
  programs.noctalia.settings.widget.wallpaper = {
    glyph = "wallpaper-selector";
    custom_image = "";
    custom_image_colorize = false;
  };
}
