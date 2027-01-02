{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  imports = [
    ./bar
    ./desktop
    ./desktop-widgets
    ./services
    ./dock.nix
    ./lockscreen.nix
    ./panel.nix
    ./theme.nix
  ];

  # https://github.com/noctalia-dev/noctalia
  # https://docs.noctalia.dev/noctalia/
  # https://nix-community.github.io/home-manager/options/home-manager/programs/noctalia.html
  programs.noctalia = {
    enable = true;
    systemd.enable = false;
    checkConfig = true;
    customPalettes = { };
    # https://docs.noctalia.dev/noctalia/configuration/
    settings = {
    };
  };
}
