{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/desktop/window-switcher/
  programs.noctalia.settings.shell.panel = {
    open_near_click_session = true;
  };
}
