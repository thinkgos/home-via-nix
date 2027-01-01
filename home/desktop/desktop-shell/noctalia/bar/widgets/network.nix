{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/network/
  programs.noctalia.settings.widget.network = {
    show_label = true;
    glyph_position = "before";
    peek = false;
    peek_delay_ms = 100;
    vpn_status = "replace";
    show_vpn_label = false;
  };
}
