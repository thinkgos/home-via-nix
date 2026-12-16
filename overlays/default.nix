{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  nixpkgs.overlays = [
    inputs.niri.overlays.niri
    (import ../overlays/packages.nix { inherit config lib; })
    (import ../overlays/npins.nix { inherit config lib; })
    (import ../overlays/nixpkgs.nix {
      inherit
        config
        lib
        pkgs
        inputs
        ;
    })
  ];
}
