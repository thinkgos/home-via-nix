{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/desktop/window-switcher/?section=hot-corners#hot-corners
  programs.noctalia.settings.hot_corners = {
    enabled = false;
    delay_ms = 250;
    bottom_left.action = "window-switcher";
    # bottom_right = {
    #   action = "command";
    #   command = "";
    # };
  };
}
