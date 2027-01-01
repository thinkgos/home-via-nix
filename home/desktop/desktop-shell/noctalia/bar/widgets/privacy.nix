{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/privacy/
  programs.noctalia.settings.widget.privacy = {
    type = "privacy";
    hide_inactive = true;
    icon_spacing = 4;
    active_color = "primary";
    inactive_color = "outline_variant";
  };
}
