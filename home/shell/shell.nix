{
  config,
  lib,
  pkgs,
  customize,
  ...
}:
{
  imports = [
    ./zsh.nix
  ]
  ++ lib.optional (builtins.elem "nushell" customize.apps) ./nushell/nushell.nix;

  home.sessionVariables = {
    BAT_PAGER = "less -r";
  };

  home.shellAliases = {
    # the top level attribute names.
    # If you need to use a shell specific feature
    # then make sure to use a shell specific option
    cat = "bat -p";
    nv = "nvim";
    tf = "terraform";
    trash = "trash -v";
  };
}
