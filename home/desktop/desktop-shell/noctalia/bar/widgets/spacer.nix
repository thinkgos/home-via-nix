{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/spacer/
  programs.noctalia.settings.widget.spacer = {
    length = 20;
    expand = false;
    interactive = false;
  };
}
