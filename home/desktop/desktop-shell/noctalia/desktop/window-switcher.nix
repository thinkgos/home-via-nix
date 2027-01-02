{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/desktop/window-switcher/
  programs.noctalia.settings.shell.window_switcher = {
    style = "compact";
    mru = false;
    show_caption = true;
    show_count = true;
    show_app_icon = true;
    show_all_outputs = true;
    current_workspace_only = false;
    colorize_icons = false;
  };
}
