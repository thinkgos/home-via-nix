{
  config,
  lib,
  pkgs,
  ...
}:
{

  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    enableNushellIntegration = true;
    shellWrapperName = "y";
    extraPackages = with pkgs; [ glow ];
  };
}
