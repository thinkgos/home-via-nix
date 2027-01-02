{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/media/
  programs.noctalia.settings.widget.media = {
    album_art_only = false;
    rotate_album_art = false;
    circular_album_art = false;
    hide_album_art = false;
    hide_artist = false;
    artist_first = false;
    glyph_position = "before";
    peek = false;
    peek_delay_ms = 100;
    min_length = 80;
    max_length = 220;
    art_size = 16;
    title_scroll = "while_playing";
    show_progress = true;
    hide_when_no_media = true;
    hide_when_idle = true;
  };
}
