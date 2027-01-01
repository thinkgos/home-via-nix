{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/bluetooth/
  programs.noctalia.settings.widget.bluetooth = {
    show_label = true;
    glyph_position = "before";
    peek = false;
    peek_delay_ms = 100;
    hide_when_adapter_off = false;
    hide_when_no_connected_device = false;
  };
}
