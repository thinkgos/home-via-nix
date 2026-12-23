{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./agents
    ./claude
    ./codex
    ./deepseek
    ./opencode
    ./herdr
  ];

  home.packages = with pkgs; [
    rtk # harness proxy
    skills # The open agent skills tool
    openspec # AI-native system for spec-driven development
  ];
}
