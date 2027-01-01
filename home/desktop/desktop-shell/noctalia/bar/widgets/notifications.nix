{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/notifications/
  programs.noctalia.settings.widget.notifications = {
    hide_when_no_unread = false;
  };
}
