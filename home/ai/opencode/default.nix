{
  config,
  lib,
  pkgs,
  ...
}:
{
  # https://opencode.ai/docs/
  # https://nix-community.github.io/home-manager/options/home-manager/programs/opencode.html
  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
  };
}
