{
  config,
  lib,
  pkgs,
  ...
}:
{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "sublimetext4"
      "albert"
      "claude-code"
      "chatgpt"
      "chatgpt-primary-runtime"
      "rtk"
      "google-chrome"
      "vscode"
    ];
}
