{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.carapace = {
    enable = false;
    enableZshIntegration = true;
    enableNushellIntegration = true;
  };
}
