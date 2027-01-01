{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/theming/
  programs.noctalia.settings.theme = {
    mode = "dark";
    shell_mode = "dark";
    source = "community";
    builtin = "Catppuccin";
    community_palette = "Catppuccin Mocha Mauve-Lavender";
    wallpaper_scheme = "m3-content";
    pure_black_dark = false;
    terminal_colors = "palette";
    sync_color_scheme = true;
  };
}
