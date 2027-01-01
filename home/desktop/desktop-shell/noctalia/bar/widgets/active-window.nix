{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/active-window/
  programs.noctalia.settings.widget.active_window = {
    colorize_icons = false;
    min_length = 80;
    max_length = 260;
    icon_size = 16;
    title_scroll = "always";
    display = "icon_and_text";
    show_empty_label = false;
    empty_label = "Nothing focused";
  };
}
