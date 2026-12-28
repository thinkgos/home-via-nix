{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    silent = false;
    mise.enable = true;
    nix-direnv.enable = true;
  };
}
