{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./atuin.nix
    ./carapace.nix
    ./direnv.nix
    ./fzf.nix
    ./skim.nix
    ./yazi.nix
    ./zoxide.nix
  ];
  # home.packages = with pkgs; [ ];
}
