{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  # https://docs.noctalia.dev/noctalia/dock/
  programs.noctalia.settings.bar = {
    order = [ "default" ];
    default = {
      enabled = false;
    };
  };
}
