{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/tray/
  programs.noctalia.settings.widget.tray = {
    colorize_icons = false;
    hidden = [ ];
    pinned = [ ];
    hide_passive = true;
    match_adjacent_spacing = false;
    drawer = false;
    glyph = "";
    glyph_position = "before";
    peek = false;
    peek_delay_ms = 100;
    drawer_columns = 3;
    drawer_item_size = 20;
    drawer_background_opacity = 0.85;
    detached_panel = false;
    icon_override_blacklist = [ "blueman" ];
    icon_type = "symbolic";
  };
}
