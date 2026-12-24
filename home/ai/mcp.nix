{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    codegraph # Pre-indexed code knowledge graph for AI coding agents
  ];
  programs.mcp = {
    enable = true;
    servers = {
      codegraph = {
        enabled = true;
        command = "${pkgs.codegraph}/bin/codegraph";
        args = [
          "serve"
          "--mcp"
        ];
      };
      drawio = {
        enabled = true;
        command = "drawio-mcp";
        args = [ ];
      };
    };
  };
}
