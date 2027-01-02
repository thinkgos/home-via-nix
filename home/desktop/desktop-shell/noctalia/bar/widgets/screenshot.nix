{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/screenshot/
  programs.noctalia.settings.widget.screenshot = {
    glyph = "screenshot";
    custom_image = "";
    custom_image_colorize = false;
    actions = {
      left = "screenshot-region";
    };
  };
}
