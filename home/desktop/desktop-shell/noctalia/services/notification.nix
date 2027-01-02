{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/services/notifications/
  programs.noctalia.settings.notification = {
    enable_daemon = false;
  };
}
