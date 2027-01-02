{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/services/bluetooth/
  programs.noctalia.settings.bluetooth = {
    connect_when_enabled = false;
    connection_notifications = true;
  };
}
