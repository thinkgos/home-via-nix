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
      "rtk"
      "google-chrome"
      "vscode"
    ];
}
