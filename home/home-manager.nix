{
  config,
  lib,
  pkgs,
  ...
}:
{
  # Home Manager install and manage itself.
  # https://nix-community.github.io/home-manager/options/home-manager/programs/home-manager.html
  programs.home-manager = {
    enable = true;
  };
}
