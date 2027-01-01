{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  home.packages = with pkgs; [ ] ++ lib.optional (builtins.elem "chatgpt" customize.apps) chatgpt;
}
