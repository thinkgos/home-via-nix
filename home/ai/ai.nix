{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./claude
    ./codex
    ./deepseek
    ./opencode
    ./herdr
    ./mcp.nix
    ./skill.nix
  ];

  home.packages = with pkgs; [
    rtk # harness proxy
    skills # The open agent skills tool
    openspec # AI-native system for spec-driven development
  ];
}
