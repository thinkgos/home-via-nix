{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./mcp.nix
    ./claude
    ./codex
    ./deepseek
    ./opencode
    ./herdr
  ];

  home.packages = with pkgs; [
    rtk # harness proxy
  ];
}
