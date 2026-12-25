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
  ];

  home.packages = with pkgs; [
    rtk # harness proxy
    skills # The open agent skills tool
    openspec # AI-native system for spec-driven development
    ctx7 # Context7 CLI - Manage AI coding skills and documentation context
  ];
}
