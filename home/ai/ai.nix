{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  imports = [
    ./claude
    ./codex
    ./deepseek
    ./herdr
    ./mcp.nix
  ]
  ++ lib.optional (builtins.elem "opencode" customize.apps) ./opencode;

  home.packages = with pkgs; [
    rtk # harness proxy
    skills # The open agent skills tool
    openspec # AI-native system for spec-driven development
    ctx7 # Context7 CLI - Manage AI coding skills and documentation context
  ];
}
